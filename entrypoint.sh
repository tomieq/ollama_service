#!/bin/bash

export OLLAMA_MAX_LOADED_MODELS=2

echo "🐇 Starting Ollama engine..."
# Start Ollama in the background.
/bin/ollama serve &
# Record Process ID.
pid=$!

while ! ollama list > /dev/null 2>&1; do
    sleep 1
done
echo "🟢 Ollama engine is ready!"

pull() {
    if ollama list | grep -q "$1"; then
        echo "✅ mMdel $1 already installed"
    else
        echo "🚀 Pulling model $1"
        ollama pull $1
        echo "🏁 Model $1 downloaded!"
    fi
}

pull "gemma3:1b"
pull "qwen2.5-coder:1.5b"


echo "🧠 Installed models:"
ollama list
wait $pid
