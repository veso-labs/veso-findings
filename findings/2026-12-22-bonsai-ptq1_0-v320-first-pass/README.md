# Bonsai 2.5 27B PTQ1_0 on V320 — first pass

Status: `preliminary`

Date: 2026-12-22

## Claim

The Ternary-Bonsai 2.5 27B PTQ1_0 GGUF loads and runs on one AMD Radeon Pro WX 9100 / V320 GPU. It uses the Vulkan backend and the PTQ1_0 matmul path.

This is a first-pass function test. It is not a quality evaluation and it is not the full VESO ternary gate.

## Artifact

- Model: `prism-ml/Ternary-Bonsai-2.5-27B-GGUF`
- File: `Ternary-Bonsai-2.5-27B-PTQ1_0.gguf`
- Size: `5.57 GiB` as reported by `llama-bench`
- Parameters: `26.90 B` as reported by `llama-bench`
- Architecture: `qwen35`
- Prism metadata: present, with `sign_mode=explicit`
- License: Apache-2.0 per the model page. Verify it before redistribution.
- SHA-256: not recorded in this first pass

## Environment

- GPU: AMD Radeon Pro WX 9100 / V320, Vega 10, 16 GiB HBM2, `gfx900`
- Backend: `Vulkan0`, RADV VEGA10, `fp16: 1`, `bf16: 0`, matrix cores: none
- Engine base: `e748244`
- Test commit: `5f41d86` on branch `agy/ternary-first-pass`. This commit is local to a worktree and is not yet merged into `veso-engine`.
- Context: 4096 tokens
- Offload: `-ngl 99`
- Flash attention: `-fa on`

## Test result

`test-ptq1_0-vk` reported `28 passed, 0 failed`.

Two initial failures at batch size `N=8` used a tolerance for the f32 path. The non-coopmat Vulkan path uses f16 accumulation at 8 rows. The test now uses the f16 tolerance for `N >= 8`. The kernel did not change.

## Measurements

`llama-completion` with `-p "Hello" -n 8` exited with code 0. The model printed coherent partial output:

```
<think>
The user said "Hello"
```

`llama-bench` result with `-p 64 -n 32 -r 1`:

- Prompt processing: `63.87 ± 0.00 t/s`
- Token generation: `6.23 ± 0.00 t/s`

The completion log reported `14.05 t/s` prompt eval over 9 tokens and `6.11 t/s` eval over 7 runs.

## Limits

- One repetition and one machine. The result is not replicated.
- This run does not prove output quality against a CPU or upstream reference.
- This run does not cover Pack-of-Pups or PTQ1_S.
- The model uses `sign_mode=explicit`, not `explicit-post`.
- The test commit is local to a worktree and is not in the public engine snapshot.
- The model SHA-256 and the exact model page license must be checked before the status changes.

## Evidence files

- `commands.sh`: exact commands with placeholders for local paths.
- `data/llama-completion.log`: completion run output.
- `data/llama-bench.log`: benchmark table.
- `data/test-ptq1_0-vk.log`: CPU and Vulkan test output.
