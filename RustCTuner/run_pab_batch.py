#!/usr/bin/env python3
"""Run the Rust side of the 11 Paired Algorithm Benchmarks (PAB).

Place the adapted dataset in PAB/ at the repository root or use --benchmark-root.
Examples from RustCTuner/:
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

import run_rustc_batch as batch


HERE = Path(__file__).resolve().parent
RESULTS = HERE / "results"
GROUPS = {
    "primary": ("rustc_algorithm_batch_results", ("CompTuner", "PDCAT", "GroupTuner")),
    "other": ("rustc_algorithm_other_methods_results", ("RIO", "SRTuner", "CFSCA")),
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
    project = root / "Rust"
    for path in (project / "Cargo.toml", project / "bench_common.rs"):
        if not path.is_file():
            raise ValueError(f"Missing Rust project file: {path}")
    for case in cases:
        source = root / case["rust_source"]
        if source != project / "src" / "bin" / (case["name"] + ".rs"):
            raise ValueError(f"Unexpected Rust source for {case['name']}: {source}")
        for path in (source, root / case["input"]):
            if not path.is_file():
                raise ValueError(f"Missing PAB file: {path}")
    return cases


def build_command(root, case, method, run_dir):
    # An absolute source path selects PAB instead of the default PolyBench tree.
    source = root / case["rust_source"]
    cwd, cmd = batch.build_method_command(method, str(source), run_dir)
    cmd[0] = sys.executable
    # Resolve input paths relative to the benchmark root.
    cmd += ["--exec_param", shlex.join(["--input", str(root / case["input"])])]
    return cwd, cmd


def preflight(root, cases, groups):
    project = root / "Rust"
    version = subprocess.check_output(["rustc", "--version"], cwd=project, text=True).strip()
    print(version, flush=True)
    if "nightly" not in version and not batch.USE_RUSTC_BOOTSTRAP:
        raise ValueError("MIR tuning requires a nightly Rust toolchain.")
    metadata = subprocess.check_output(
        ["cargo", "metadata", "--offline", "--no-deps", "--format-version", "1"],
        cwd=project, text=True,
    )
    bins = {target["name"] for package in json.loads(metadata)["packages"]
            for target in package["targets"] if "bin" in target["kind"]}
    if PROGRAMS - bins:
        raise ValueError(f"Missing Cargo binaries: {sorted(PROGRAMS - bins)}")
    if batch.DEFAULT_BUDGET != 5000:
        raise ValueError("The PAB tuning budget must be 5000 seconds per job.")
    for group in groups:
        folder, methods = GROUPS[group]
        for method in methods:
            cwd, cmd = build_command(root, cases[0], method, RESULTS / folder)
            for option in ("--pipeline_file", "--group_file"):
                if option in cmd and not Path(cmd[cmd.index(option) + 1]).is_file():
                    raise ValueError(f"Missing {option} for {method}")
            if method == "PDCAT" and not any((cwd / "data").glob("data_*.jsonl")):
                raise ValueError("Missing PDCAT training data.")
            # Import the actual tuner with the selected interpreter, without tuning.
            subprocess.run([sys.executable, cmd[1], "--help"], cwd=cwd,
                           stdout=subprocess.DEVNULL, check=True)


def completed(run_dir):
    files = (run_dir / name for name in ("run.log", "time.csv", "iter.csv"))
    if not all(path.is_file() and path.stat().st_size > 0 for path in files):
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
                cwd, cmd = build_command(root, case, method, directory)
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
    parser.add_argument("--start_repeat", type=int, default=0, help="First repeat (default: 1 with --resume, otherwise the next repeat)")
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
    except (OSError, ValueError, KeyError, TypeError, subprocess.CalledProcessError) as error:
        parser.error(str(error))
    if failed:
        sys.exit(f"{failed} jobs failed. See failed_programs.log in the corresponding results directory.")


if __name__ == "__main__":
    main()
