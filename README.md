# Can Existing Compiler Auto-tuning Experience Transfer to Rust? An Empirical Study

This repository contains the source code and experimental data for a study of six compiler auto-tuning methods on 52 Rust programs, 41 of which have matching C implementations.

## Contents

```text
.
|-- data/       summarized experimental results and RQ3 case studies
|-- figures/    rendered PNG figures
|-- LLVMTuner/  LLVM-side tuning methods and batch runners
`-- RustCTuner/ rustc-side tuning methods and batch runners
```

## Experimental Data

### Benchmarks

| Benchmark suite and source | Rust programs | Matched C/Rust pairs |
|---|---:|---:|
| [PolyBench/C](https://github.com/MatthiasJReisinger/PolyBenchC-4.2.1) and [PolyBench-rs](https://github.com/JRF63/polybench-rs) | 30 | 30 |
| [Paired Algorithm Benchmarks (PAB)](https://github.com/yzhang71/Rust_C_Benchmarks/tree/d4b24bdb786796057f97e55899b5ee9b4951d688/Benchmarks/Algorithm_Benchmarks), adapted from [Zhang et al. (ASE 2022)](https://doi.org/10.1145/3551349.3559494) | 11 | 11 |
| [rustc-perf runtime benchmarks](https://github.com/rust-lang/rustc-perf/tree/master/collector/runtime-benchmarks) | 11 | — |
| **Total** | **52** | **41** |


### Research Questions and Files

The six methods are RIO, SRTuner, CFSCA, CompTuner, PDCAT, and GroupTuner.

| RQ | Focus | Data | Figures |
|---|---|---|---|
| RQ1 | Tuning effectiveness on Rust | [Rust speedups](data/rustc_benchmarks_speedups.json) | [Fig. 1](figures/rustc_method_improvement_bins_line.png) |
| RQ2 | Method selection across languages | [LLVM](data/llvm_polybench_speedups.json) and [Rust](data/rustc_benchmarks_speedups.json) speedups for 41 pairs | [Fig. 2](figures/llvm_rustc_avg_improvement_slope_dumbbell.png), [Fig. 3](figures/Rustc_minus_LLVM_program_method_direction_heatmap_landscape.png) |
| RQ3 | Direct reuse of LLVM configurations in rustc | [1,230 transfers](data/llvm_to_rustc_polybench_transfer_speedups.json) and [case studies](#rq3-case-studies) | [Fig. 4](figures/rerun_llvm_to_rustc_transfer_improvement_bins_bar.png) |
| RQ4 | Tuning MIR and LLVM separately or jointly | [Single-stage](data/rustc_mir_llvm_ablation_speedups.json), [joint](data/rustc_benchmarks_speedups.json), and [combined vs. joint](data/rustc_mir_llvm_combined_joint_speedups.json) results | [Fig. 5](figures/rustc_ablation_best_count_grouped_bar.png) |

### Data Format

The five main JSON files group speedups by program and method. Each speedup uses the corresponding default optimized build as the baseline.

```text
Speedup = Baseline runtime / Tuned runtime
Improvement (%) = (Speedup - 1) × 100
```

| File | Coverage | Fields |
|---|---|---|
| [`llvm_polybench_speedups.json`](data/llvm_polybench_speedups.json) | 41 C programs × 6 methods | `1250s`, `2500s`, `5000s` |
| [`rustc_benchmarks_speedups.json`](data/rustc_benchmarks_speedups.json) | 52 Rust programs × 6 methods | `1250s`, `2500s`, `5000s` |
| [`llvm_to_rustc_polybench_transfer_speedups.json`](data/llvm_to_rustc_polybench_transfer_speedups.json) | 41 pairs × 6 methods × 5 configurations | `rank_1` through `rank_5` |
| [`rustc_mir_llvm_ablation_speedups.json`](data/rustc_mir_llvm_ablation_speedups.json) | 52 Rust programs × 3 methods × 2 stages | `mir` and `llvm`, each with `1250s` and `2500s` |
| [`rustc_mir_llvm_combined_joint_speedups.json`](data/rustc_mir_llvm_combined_joint_speedups.json) | 52 Rust programs × 3 methods | `combined_mir_llvm`, `joint_mir_llvm` |

Both files with `polybench` in their names include PAB. Match program names across languages by treating hyphens and underscores alike, as in `fdtd-2d` and `fdtd_2d`.

- **Tuning results** — The standard selection rule ranks five independent runs by their final best valid speedup and selects the median run. Each checkpoint reports the best valid speedup reached by that time in the selected run.
- **Direct transfer** — Each value reports the speedup on Rust when reusing an LLVM configuration selected for the corresponding C program.
- **Combined and joint tuning** — `combined_mir_llvm` reports the speedup from combining independently tuned MIR and LLVM settings. `joint_mir_llvm` reports the speedup from tuning both stages together.

### RQ3 Case Studies

Each case isolates the effect of toggling one LLVM pass.

| Program and assembly | Tuning method | LLVM pass | Observed code changes |
|---|---|---|---|
| [`syrk`](data/RQ3_case%20study/assembly/syrk/) | RIO | Inlining | Rust only |
| [`mvt`](data/RQ3_case%20study/assembly/mvt/) | SRTuner | Loop vectorization | C only |
| [`2mm`](data/RQ3_case%20study/assembly/2mm/) | CFSCA | Loop rotation | Both C and Rust |

In [`cases.json`](data/RQ3_case%20study/cases.json), `identical_elf` records whether the binaries with the pass enabled and disabled are byte-identical. When they differ, `off_seconds` and `on_seconds` give the paired runtimes, and `median_off_over_on` is the median of the five ratios `off_seconds[i] / on_seconds[i]`.

## Figures

**Fig. 1 · RQ1. Rust improvement distribution after 5,000 seconds**

![Rust improvement distribution](figures/rustc_method_improvement_bins_line.png)

**Fig. 2 · RQ2. Average improvement on C and Rust**

![Average improvement by method](figures/llvm_rustc_avg_improvement_slope_dumbbell.png)

**Fig. 3 · RQ2. Improvement differences by program and method**

![Rust minus C improvement heatmap](figures/Rustc_minus_LLVM_program_method_direction_heatmap_landscape.png)

Each cell shows Rust improvement minus C improvement in percentage points. Green indicates larger gains on Rust and red indicates larger gains on C.

**Fig. 4 · RQ3. Rust improvement after direct configuration reuse**

![Improvement distribution for reused configurations](figures/rerun_llvm_to_rustc_transfer_improvement_bins_bar.png)

**Fig. 5 · RQ4. Best counts for MIR-only, LLVM-only, and joint tuning at 2,500 seconds**

![Best counts by search space and method](figures/rustc_ablation_best_count_grouped_bar.png)

## Running Experiments

### Experimental Environment

| Configuration | PolyBench and rustc-perf | PAB |
|---|---|---|
| OS | Ubuntu 22.04 | Ubuntu 22.04 |
| CPU | AMD EPYC 9654 | AMD EPYC 9J14 |
| vCPUs | 32 | 192 |
| Memory | 60 GB | Approximately 1.62 TB |
| rustc | 1.90.0-nightly | 1.90.0-nightly |
| LLVM/Clang | 20.1.8 | 20.1.8 |

### Dependencies

```bash
python -m pip install numpy scipy scikit-learn pandas anytree fast-histogram
```

Use a nightly Rust toolchain for MIR tuning. Ensure that `rustc`, `cargo`, `clang-20`, `opt-20`, and `llvm-link-20` are on `PATH`.

### Benchmark Preparation

Run the following commands from the repository root.

```bash
mkdir -p LLVMTuner/Benchmarks RustCTuner/Benchmarks
git clone https://github.com/MatthiasJReisinger/PolyBenchC-4.2.1.git LLVMTuner/Benchmarks/polyBench
git clone https://github.com/JRF63/polybench-rs.git RustCTuner/Benchmarks/polybench-rs
git clone https://github.com/rust-lang/rustc-perf.git RustCTuner/Benchmarks/rustc-perf
```

The [PAB link above](#benchmarks) points to the original programs. The runners require a separate copy of the adapted dataset, which is not bundled here. Place it under `PAB/` or specify `--benchmark-root /path/to/PAB`.

```text
PAB/
|-- C/              C sources, main.c wrappers, and bench_common.h
|-- Rust/           Cargo.toml, bench_common.rs, and src/bin/*.rs
|-- inputs/         shared runtime inputs
`-- manifest.json   program names and relative source and input paths
```

### Tuning Commands

Check the PAB setup without starting a search.

```bash
python LLVMTuner/run_pab_batch.py --group all --check-only
python RustCTuner/run_pab_batch.py --group all --check-only
python RustCTuner/run_pab_ablation_batch.py --check-only
```

Each command runs five repeats. For each program and method, the budget per repeat is 5,000 seconds for main tuning or 2,500 seconds per stage for ablation.

```bash
# LLVM tuning
python LLVMTuner/run_llvm_batch.py --num_repeats 5
python LLVMTuner/run_pab_batch.py --group all --num_repeats 5

# Rust tuning
python RustCTuner/run_rustc_batch.py --num_repeats 5
python RustCTuner/run_runtimebench_batch.py --num_repeats 5
python RustCTuner/run_pab_batch.py --group all --num_repeats 5

# MIR-only and LLVM-only tuning
python RustCTuner/run_rustc_ablation_batch.py --num_repeats 5
python RustCTuner/run_pab_ablation_batch.py --num_repeats 5
```

The first ablation command runs all six methods. The second defaults to the three methods reported in RQ4 (CompTuner, PDCAT, and GroupTuner). Both run MIR-only and LLVM-only searches separately.

### Options

All seven runners accept `--num_repeats`. The remaining options below apply to the PAB runners.

| Option | Description |
|---|---|
| `--num_repeats N` | Run N independent repeats. |
| `--benchmark-root PATH` | Use the adapted PAB dataset at PATH. |
| `--group` | `primary` (default) selects CompTuner, PDCAT, and GroupTuner. `other` selects RIO, SRTuner, and CFSCA. `all` selects all six. |
| `--scope` | For PAB ablation, select `mir`, `llvm`, or `both` (default) for separate single-stage runs. |
| `--check-only` | Validate the setup without running experiments. |
| `--resume` | Skip completed jobs and archive partial jobs before restarting them. |

Logs and results are stored in `LLVMTuner/results/` and `RustCTuner/results/`. Use `--help` on any runner for the full list of options.
