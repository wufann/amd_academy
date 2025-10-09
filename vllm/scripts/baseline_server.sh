export VLLM_USE_V1=1
export VLLM_USE_TRITON_FLASH_ATTN=1
export VLLM_ROCM_USE_AITER=0
export VLLM_ROCM_USE_AITER_RMSNORM=1
export VLLM_ROCM_USE_AITER_LINEAR=1
export VLLM_ROCM_USE_AITER_MHA=1
export VLLM_ROCM_USE_AITER_PAGED_ATTN=1
export VLLM_RPC_TIMEOUT=18000
export SAFETENSORS_FAST_GPU=1

vllm serve /data/Qwen3-4B \
        --served-model-name qwen3_4b \
        --trust-remote-code \
        -tp 1 \
        --no-enable-prefix-caching \
        --no-enable-chunked-prefill \
        --disable-log-requests \
        --max-model-len 32768 \
        --block-size 16 \
        --gpu_memory_utilization 0.95

