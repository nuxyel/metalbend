# Release watch: v2.0.41 against v2.0.40

Bend v2.0.41 (4196f030447a) against v2.0.40 (624dd9f4607c), every workload counted under Cachegrind on one thread with both versions on one machine (clang 18.1.3, valgrind 3.22.0). A finding is a change in instructions beyond 0.1% or in simulated D1 misses beyond 5%, or an output that is not its oracle.

| workload | instructions | D1 misses | output | verdict |
|---|---:|---:|---|---|
| adamw | +0.00% | -0.00% | its oracle | same |
| attention-step | +59.58% | +0.01% | its oracle | regression |
| block-step | +83.37% | +0.00% | its oracle | regression |
| bpe-encode | +0.00% | +0.08% | its oracle | same |
| gemm-fork | +83.44% | +0.01% | its oracle | regression |
| gemm-tile8 | 2.26x | -0.01% | its oracle | regression |
| llama-token | - | - | compile-failed | bits |
| matvec-bands | -0.00% | -0.06% | its oracle | same |
| mnist-fork | +50.85% | +0.00% | its oracle | regression |
| mnist-step | +1.86% | +0.02% | its oracle | regression |
| read-bf16 | -0.02% | -0.01% | its oracle | same |
| read-binary | +0.00% | -0.00% | its oracle | same |
| read-native | +0.00% | +0.02% | its oracle | same |
| rmsnorm-step | +0.00% | +0.00% | its oracle | same |
| softmax-ce | -0.22% | +0.00% | its oracle | improvement |
| softmax-ce-array | +0.00% | +0.01% | its oracle | same |

8 of 16 workloads moved or changed their output.
- attention-step: regression, instructions +59.58%
- block-step: regression, instructions +83.37%
- gemm-fork: regression, instructions +83.44%
- gemm-tile8: regression, instructions 2.26x
- llama-token: bits, compile-failed on the new Bend
- mnist-fork: regression, instructions +50.85%
- mnist-step: regression, instructions +1.86%
- softmax-ce: improvement, instructions -0.22%

The counts: `track/runs/2026-12-11-v2.0.40-v2.0.41/` on the `data` branch.
The run: https://github.com/nuxyel/metalbend/actions/runs/48680766357.
