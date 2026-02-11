#!/bin/bash

export OLLAMA_MAX_LOADED_MODELS=1

echo "🐇 Starting Ollama engine..."
# Start Ollama in the background.
/bin/ollama serve &
# Record Process ID.
pid=$!

while ! ollama list > /dev/null 2>&1; do
    sleep 1
done
echo "🟢 Ollama engine is ready!"

ollama list

pull() {
    if ollama list | grep -q "$1"; then
        echo "✅ mMdel $1 already installed"
    else
        echo "🚀 Pulling model $1"
        ollama pull $1
        echo "🏁 Model $1 downloaded!"
    fi
}

# 3.3 GB
pull "hf.co/unsloth/gemma-3-4b-it-GGUF:Q4_K_M"

# 986MB
#pull "qwen2.5-coder:1.5b"
# 1.9GB
#pull "qwen2.5-coder:3b"
# 4.7GB
# pull "qwen2.5-coder:7b"

echo "🧠 Installed models:"
ollama list
wait $pid
