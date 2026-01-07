#!/bin/bash

set -e

MODEL_DIR=models
MODEL_FILE=${LLAMA_ARG_HF_REPO#*:}
HF_REPO=${LLAMA_ARG_HF_REPO%:*}
[ -z "$MODEL_FILE" ] && MODEL_FILE=Q4_K_M.gguf
MODEL_PATH=${MODEL_DIR}/${MODEL_FILE}

if [ ! -f "${MODEL_PATH}" ]; then
  mkdir -p ${MODEL_DIR}
  curl -L "https://huggingface.co/${HF_REPO}/resolve/main/${MODEL_FILE}" -o ${MODEL_PATH}
fi

# Build offload flag from env var
OFFLOAD_FLAG=""
[ -n "$LLAMA_OFFLOAD_LAYERS" ] && OFFLOAD_FLAG="-ngl $LLAMA_OFFLOAD_LAYERS"

exec gosu llama llama-server -m ${MODEL_PATH} $OFFLOAD_FLAG --host 0.0.0.0 --port 8082 "$@"
