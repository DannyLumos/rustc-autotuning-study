#!/usr/bin/env python3
"""Run the C side of the 11 Paired Algorithm Benchmarks (PAB).

Place the adapted dataset in PAB/ at the repository root or use --benchmark-root.
Examples from LLVMTuner/:
    python run_pab_batch.py --group all --check-only
    python run_pab_batch.py --num_repeats 5
    python run_pab_batch.py --group other --num_repeats 5
    python run_pab_batch.py --group all --num_repeats 5 --start_repeat 1 --resume
"""

import argparse
import fcntl
import json
import shlex
import shutil
import subprocess
import sys
from datetime import datetime
from pathlib import Path

import run_llvm_batch as batch


HERE = Path(__file__).resolve().parent
RESULTS = HERE / "results"
GROUPS = {
    "primary": ("llvm_algorithm_batch_results", ("CompTuner", "PDCAT", "GroupTuner")),
    "other": ("llvm_algorithm_other_methods_results", ("RIO", "SRTuner", "CFSCA")),
}
PROGRAMS = {
    "rod_cutting", "cocktail_sort", "hummingDist", "stooge_sort", "coin_change",
    "longest_common_subsequence", "fibonacci_search", "binary_search", "comb_sort",
    "quick_sort", "bubble_sort",
}


def load_cases(root):
    manifest = root / "manifest.json"
    if not manifest.is_file():
        raise ValueError(f"Missing {manifest}. Set --benchmark-root to the adapted PAB directory.")
    cases = json.loads(manifest.read_text(encoding="utf-8"))
    if len(cases) != len(PROGRAMS) or {case["name"] for case in cases} != PROGRAMS:
        raise ValueError("Expected one manifest entry for each of the 11 PAB programs.")
    for case in cases:
        directory = root / case["llvm_source_dir"]
        if directory.name != case["name"] or list(directory.glob("*.c")) != [directory / "main.c"]:
            raise ValueError(f"Expected a single main.c in {directory} for {case['name']}.")
        for path in (root / case["c_source"], root / case["input"], root / "C/bench_common.h"):
            if not path.is_file():
                raise ValueError(f"Missing PAB file: {path}")
    return cases


def build_command(root, case, method, run_dir, source_dir):
    # The shared builder accepts absolute source directories. PAB uses standalone
    # C programs, so omit the two PolyBench-specific build options.
    cwd, cmd = batch.build_method_command(method, str(source_dir), run_dir)
    for option in ("--include_dir", "--extra_c_file"):
        i = cmd.index(option)
        del cmd[i:i + 2]
    cmd[0] = sys.executable
    # Resolve input paths relative to the benchmark root.
    cmd += ["--exec_param", shlex.join(["--input", str(root / case["input"])])]
    return cwd, cmd


def preflight(root, cases, groups):
    for tool in (batch.CLANG_PATH, batch.OPT_PATH, "llvm-link-20"):
        if not shutil.which(tool):
            raise ValueError(f"Required tool missing from PATH: {tool}")
    for group in groups:
        folder, methods = GROUPS[group]
        for method in methods:
            case = cases[0]
            cwd, cmd = build_command(root, case, method, RESULTS / folder,
                                     root / case["llvm_source_dir"])
            for option in ("--pipeline_file", "--group_file"):
                if option in cmd and not Path(cmd[cmd.index(option) + 1]).is_file():
                    raise ValueError(f"Missing {option} for {method}")
            if method == "PDCAT" and not any((cwd / "data").glob("data_*.txt")):
                raise ValueError("Missing PDCAT training data.")
            # Import the actual tuner with the selected interpreter, without tuning.
            subprocess.run([sys.executable, cmd[1], "--help"], cwd=cwd,
                           stdout=subprocess.DEVNULL, check=True)


def prepare_source(root, case, group, output):
    if group == "primary":
        return root / case["llvm_source_dir"]
    # Copy the source and header into an isolated directory.
    directory = output / "sources" / case["name"]
    directory.mkdir(parents=True, exist_ok=True)
    for source, name in ((root / case["c_source"], "main.c"),
                         (root / "C/bench_common.h", "bench_common.h")):
        dest = directory / name
        if not dest.exists():
            shutil.copyfile(source, dest)
        elif dest.read_bytes() != source.read_bytes():
            raise ValueError(f"Existing source differs from the selected dataset: {dest}")
    if len(list(directory.glob("*.c"))) != 1:
        raise ValueError(f"Unexpected additional C files in {directory}")
    return directory


def completed(run_dir):
    if not all((run_dir / name).is_file() for name in ("run.log", "time.csv", "iter.csv")):
        return False
    for line in reversed((run_dir / "run.log").read_text(errors="replace").splitlines()):
        if "] RETURN CODE:" in line:
            return line.endswith("RETURN CODE: 0")
        if "] CMD:" in line:
            break
    return False


def run_group(root, cases, group, repeats, resume):
    folder, methods = GROUPS[group]
    output = RESULTS / folder
    archive = output / "checkpoints" / datetime.now().strftime("partial_%Y%m%d_%H%M%S_%f")
    failed = 0
    for repeat in repeats:
        for case in cases:
            source = prepare_source(root, case, group, output)
            for method in methods:
                job = Path(f"repeat_{repeat}") / method / case["name"]
                directory = output / job
                if directory.exists() and any(directory.iterdir()):
                    if not resume:
                        raise ValueError(f"Results already exist in {directory}. Use --resume.")
                    if completed(directory):
                        print("Skipping completed job", job, flush=True)
                        continue
                    (archive / job).parent.mkdir(parents=True, exist_ok=True)
                    shutil.move(str(directory), str(archive / job))
                cwd, cmd = build_command(root, case, method, directory, source)
                print("Running", job, flush=True)
                batch.append_text(output / "master_run.log", f"[{batch.now_str()}] START {job}")
                ok, code = batch.run_cmd(cmd, cwd, directory / "run.log")
                status = "DONE" if ok else "FAILED"
                message = f"[{batch.now_str()}] {status} {job} return_code={code}"
                batch.append_text(output / "master_run.log", message)
                if not ok:
                    failed += 1
                    batch.append_text(output / "failed_programs.log", message)
    return failed


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--benchmark-root", type=Path, default=HERE.parent / "PAB")
    parser.add_argument("--group", choices=(*GROUPS, "all"), default="primary",
                        help="primary: CompTuner, PDCAT, GroupTuner (default). other: RIO, SRTuner, CFSCA.")
    parser.add_argument("--num_repeats", type=int, help="Number of repeats to run or check")
    parser.add_argument("--start_repeat", type=int, default=0, help="First repeat (0 selects the next repeat)")
    parser.add_argument("--check-only", action="store_true", help="Check inputs and tools without tuning")
    parser.add_argument("--resume", action="store_true", help="Skip completed jobs and archive partial jobs")
    args = parser.parse_args()
    if args.num_repeats is None and not args.check_only:
        parser.error("Specify --num_repeats to start tuning.")
    count = 1 if args.num_repeats is None else args.num_repeats
    if count < 1 or args.start_repeat < 0:
        parser.error("--num_repeats must be positive and --start_repeat nonnegative.")
    groups = list(GROUPS) if args.group == "all" else [args.group]
    root = args.benchmark_root.expanduser().resolve()
    try:
        cases = load_cases(root)
        methods = [m for group in groups for m in GROUPS[group][1]]
        print(f"{len(cases)} programs, {', '.join(methods)}, {count} repeat(s), "
              f"{len(cases) * len(methods) * count} jobs, {batch.DEFAULT_BUDGET}s per job", flush=True)
        preflight(root, cases, groups)
        if args.check_only:
            print("Checks passed.")
            return
        RESULTS.mkdir(parents=True, exist_ok=True)
        with (RESULTS / ".pab.lock").open("a") as lock:
            fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
            start = args.start_repeat or (1 if args.resume else max(
                batch.detect_next_repeat_index(RESULTS / GROUPS[g][0]) for g in groups))
            repeats = range(start, start + count)
            failed = sum(run_group(root, cases, g, repeats, args.resume) for g in groups)
    except BlockingIOError:
        parser.error("Another PAB batch is already running.")
    except (OSError, ValueError, KeyError, subprocess.CalledProcessError) as error:
        parser.error(str(error))
    if failed:
        sys.exit(f"{failed} jobs failed. See failed_programs.log in the corresponding results directory.")


if __name__ == "__main__":
    main()
