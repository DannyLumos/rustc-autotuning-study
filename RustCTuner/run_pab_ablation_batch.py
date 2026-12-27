#!/usr/bin/env python3
"""Run separate MIR-only and LLVM-only searches on the 11 Rust PAB programs.

Place the adapted dataset in PAB/ at the repository root or use --benchmark-root.
Examples from RustCTuner/:
    python run_pab_ablation_batch.py --group all --check-only
    python run_pab_ablation_batch.py --num_repeats 5
    python run_pab_ablation_batch.py --group other --scope mir --num_repeats 5
    python run_pab_ablation_batch.py --group all --num_repeats 5 --resume
"""

import argparse
import fcntl
import json
import shlex
import shutil
import subprocess
import sys
from contextlib import ExitStack
from datetime import datetime
from pathlib import Path

import run_pab_batch as pab
import run_rustc_ablation_batch as batch


RESULTS = pab.RESULTS / "rustc_algorithm_ablation_results"
# Use separate output directories and Cargo workspaces for each group.
FOLDERS = {
    ("primary", "llvm"): "group_1_llvm_primary",
    ("primary", "mir"): "group_2_mir_primary",
    ("other", "llvm"): "group_3_llvm_other",
    ("other", "mir"): "group_4_mir_other",
}


def build_command(root, workspace, case, method, scope, directory):
    # The batch builder's polybench branch accepts an absolute src/bin/*.rs path.
    source = workspace / case["rust_source"]
    cwd, cmd = batch.build_method_command(method, ("polybench", str(source)), directory, scope)
    cmd[:1] = [sys.executable, "-u"]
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
    if pab.PROGRAMS - bins:
        raise ValueError(f"Missing Cargo binaries: {sorted(pab.PROGRAMS - bins)}")
    if batch.DEFAULT_BUDGET != 2500:
        raise ValueError("PAB ablation requires 2500 seconds per stage.")

    checked = set()
    for group, scope in groups:
        for method in pab.GROUPS[group][1]:
            if method in checked:
                continue
            cwd, cmd = build_command(root, root, cases[0], method, scope, RESULTS)
            for option in ("--pipeline_file", "--group_file"):
                if option in cmd and not Path(cmd[cmd.index(option) + 1]).is_file():
                    raise ValueError(f"Missing {option} for {method}")
            if method == "PDCAT" and not any((cwd / "data").glob("data_*.jsonl")):
                raise ValueError("Missing PDCAT training data.")
            help_text = subprocess.check_output([*cmd[:3], "--help"], cwd=cwd, text=True)
            if "--tune_scope" not in help_text or "--exec_param" not in help_text:
                raise ValueError(f"Missing ablation or input options for {method}")
            checked.add(method)


def prepare_workspace(root, cases, output):
    workspace = output / "workspace"
    files = ["Rust/Cargo.toml", "Rust/bench_common.rs"]
    if (root / "Rust/Cargo.lock").is_file():
        files.append("Rust/Cargo.lock")
    for relative in files + [case["rust_source"] for case in cases]:
        source, dest = root / relative, workspace / relative
        if not dest.exists():
            dest.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(source, dest)
        elif dest.read_bytes() != source.read_bytes():
            raise ValueError(f"Existing workspace differs from the selected dataset: {dest}")
    return workspace


def run_group(root, cases, group, scope, repeats, resume):
    output = RESULTS / FOLDERS[group, scope]
    workspace = prepare_workspace(root, cases, output)
    archive = output / "checkpoints" / datetime.now().strftime("partial_%Y%m%d_%H%M%S_%f")
    failed = 0
    for repeat in repeats:
        for case in cases:
            for method in pab.GROUPS[group][1]:
                job = Path(f"repeat_{repeat}") / method / case["name"] / scope
                directory = output / job
                if directory.exists() and any(directory.iterdir()):
                    if not resume:
                        raise ValueError(f"Results already exist in {directory}. Use --resume.")
                    if pab.completed(directory):
                        print("Skipping completed job", job, flush=True)
                        continue
                    (archive / job).parent.mkdir(parents=True, exist_ok=True)
                    shutil.move(str(directory), str(archive / job))
                cwd, cmd = build_command(root, workspace, case, method, scope, directory)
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
    parser.add_argument("--benchmark-root", type=Path, default=pab.HERE.parent / "PAB")
    parser.add_argument("--group", choices=(*pab.GROUPS, "all"), default="primary",
                        help="primary: CompTuner, PDCAT, GroupTuner (default). other: RIO, SRTuner, CFSCA.")
    parser.add_argument("--scope", choices=("mir", "llvm", "both"), default="both",
                        help="By default, schedule two independent single-stage searches.")
    parser.add_argument("--num_repeats", type=int, help="Number of repeats to run or check")
    parser.add_argument("--start_repeat", type=int, default=0,
                        help="First repeat (default: 1 with --resume, otherwise the next repeat)")
    parser.add_argument("--check-only", action="store_true", help="Validate without creating results")
    parser.add_argument("--resume", action="store_true", help="Skip completed jobs and archive partial jobs")
    args = parser.parse_args()
    if args.num_repeats is None and not args.check_only:
        parser.error("Specify --num_repeats to start tuning.")
    count = 1 if args.num_repeats is None else args.num_repeats
    if count < 1 or args.start_repeat < 0:
        parser.error("--num_repeats must be positive and --start_repeat nonnegative.")
    groups = [(group, scope) for group, scope in FOLDERS
              if args.group in (group, "all") and args.scope in (scope, "both")]
    root = args.benchmark_root.expanduser().resolve()
    try:
        cases = pab.load_cases(root)
        jobs = len(cases) * count * sum(len(pab.GROUPS[g][1]) for g, _ in groups)
        print(f"{len(cases)} programs, group={args.group}, scope={args.scope}, "
              f"{count} repeat(s), {jobs} jobs, {batch.DEFAULT_BUDGET}s per job", flush=True)
        preflight(root, cases, groups)
        if args.check_only:
            print("Checks passed.")
            return
        with ExitStack() as locks:
            outputs = [RESULTS / FOLDERS[key] for key in groups]
            for output in outputs:
                output.mkdir(parents=True, exist_ok=True)
                lock = locks.enter_context((output / ".batch.lock").open("a"))
                fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
            start = args.start_repeat or (1 if args.resume else max(
                batch.detect_next_repeat_index(output) for output in outputs))
            repeats = range(start, start + count)
            failed = sum(run_group(root, cases, g, s, repeats, args.resume) for g, s in groups)
    except BlockingIOError:
        parser.error("A selected ablation group is already running.")
    except (OSError, ValueError, KeyError, TypeError, subprocess.CalledProcessError) as error:
        parser.error(str(error))
    if failed:
        sys.exit(f"{failed} jobs failed. Check failed_programs.log in the group results.")


if __name__ == "__main__":
    main()
