#!/usr/bin/env bash
set -euo pipefail

MODEL="${OLLAMA_MODEL:-vatistasdim/Cipher-Abliterated}"
MESSAGE="${1:-Hello! Brainstorm three useful local AI workflows.}"

curl http://localhost:11434/api/chat \
  -d "{
    \"model\": \"${MODEL}\",
    \"messages\": [
      { \"role\": \"user\", \"content\": \"${MESSAGE}\" }
    ],
    \"stream\": false,
    \"options\": {
      \"temperature\": 0.85,
      \"num_ctx\": 2048
    }
  }"

