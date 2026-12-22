#!/usr/bin/env bash
set -euo pipefail

# Replace these paths with the local build and model paths.
MODEL="/path/to/Ternary-Bonsai-2.5-27B-PTQ1_0.gguf"
BUILD="/path/to/build-vk/bin"

"$BUILD/test-ptq1_0-vk"

"$BUILD/llama-completion" \
  -m "$MODEL" \
  -dev Vulkan0 \
  -ngl 99 \
  -fa on \
  -fit off \
  -c 4096 \
  -p "Hello" \
  -n 8 < /dev/null

"$BUILD/llama-bench" \
  -m "$MODEL" \
  -dev Vulkan0 \
  -ngl 99 \
  -fa on \
  -p 64 \
  -n 32 \
  -r 1
