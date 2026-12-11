Bend v2.0.41 (4196f030447a) against v2.0.40 (624dd9f4607c), every workload counted under Cachegrind on one thread with both versions on one machine (clang 18.1.3, valgrind 3.22.0). A finding is a change in instructions beyond 0.1% or in simulated D1 misses beyond 5%, or an output that is not its oracle.

| workload | instructions | D1 misses | output | verdict |
|---|---:|---:|---|---|
| attention-step | +59.58% | +0.01% | its oracle | regression |
| block-step | +83.37% | +0.00% | its oracle | regression |
| gemm-fork | +83.44% | +0.01% | its oracle | regression |
| gemm-tile8 | 2.26x | -0.01% | its oracle | regression |
| llama-token | - | - | compile-failed | bits |
| mnist-fork | +50.85% | +0.00% | its oracle | regression |
| mnist-step | +1.86% | +0.02% | its oracle | regression |

- attention-step: instructions +59.58%
- block-step: instructions +83.37%
- gemm-fork: instructions +83.44%
- gemm-tile8: instructions 2.26x
- llama-token: compile-failed on the new Bend
- mnist-fork: instructions +50.85%
- mnist-step: instructions +1.86%

Improvements in the same run: softmax-ce (instructions -0.22%).

To count them again, from a clone of this repository (bun, clang and valgrind on PATH):

```sh
make data
scripts/count.sh v2.0.40 attention-step
scripts/count.sh v2.0.41 attention-step
scripts/count.sh v2.0.40 block-step
scripts/count.sh v2.0.41 block-step
scripts/count.sh v2.0.40 gemm-fork
scripts/count.sh v2.0.41 gemm-fork
scripts/count.sh v2.0.40 gemm-tile8
scripts/count.sh v2.0.41 gemm-tile8
scripts/count.sh v2.0.40 llama-token
scripts/count.sh v2.0.41 llama-token
scripts/count.sh v2.0.40 mnist-fork
scripts/count.sh v2.0.41 mnist-fork
scripts/count.sh v2.0.40 mnist-step
scripts/count.sh v2.0.41 mnist-step
```

The counts: `track/runs/2026-12-11-v2.0.40-v2.0.41/` on the `data` branch.
The run: https://github.com/nuxyel/metalbend/actions/runs/48680766357.
