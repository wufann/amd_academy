ISL=2048
OSL=128
PORT=8000
SEED=79
PROMPTS=128
CONCURRENCY=64

TEST="warmup test1"

for test in $TEST; do 
    echo "Running test: $test" 
    vllm bench serve \
        --backend vllm \
        --model /data/Qwen3-4B \
        --base-url http://localhost:$PORT \
        --served-model-name qwen3_4b \
        --dataset-name random \
        --random-input-len $ISL \
        --random-output-len $OSL \
        --seed $SEED \
        --max-concurrency $CONCURRENCY \
        --num-prompts $PROMPTS \
        --request-rate $CONCURRENCY \
        --ignore-eos
done 