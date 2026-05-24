# Cipher-Abliterated

Cipher-Abliterated is an adaptive conversational AI model published on Ollama at
`vatistasdim/Cipher-Abliterated`. It is designed for flexible interaction,
creative reasoning, structured output, and technical workflows through local
Ollama deployment.

Ollama model page: https://ollama.com/vatistasdim/Cipher-Abliterated

## Quick Start

Install Ollama, then run:

```bash
ollama pull vatistasdim/Cipher-Abliterated
ollama run vatistasdim/Cipher-Abliterated
```

`ollama run` will download the model automatically if it is not already present.

## Model Snapshot

| Field | Value |
| --- | --- |
| Ollama namespace | `vatistasdim/Cipher-Abliterated` |
| Default tag | `latest` |
| Published size | 2.0 GB |
| Input | Text |
| Catalog context window | 128K |
| Recommended runtime context | 2048 tokens |
| Recommended temperature | 0.85 |
| Last checked | 2026-05-25 |

The Ollama catalog lists a 128K model context window. The model card recommends
using a 2048-token runtime context for efficient local sessions.

## Strengths

- More adaptive conversational behavior.
- Strong reasoning and problem-solving ability.
- Useful for creative ideation, research, coding, and exploration tasks.
- Structured output support when the prompt asks for a clear format.
- Compatible with local agent and automation systems through Ollama.

## Local API Usage

Start the Ollama service, then call the chat API:

```bash
curl http://localhost:11434/api/chat \
  -d '{
    "model": "vatistasdim/Cipher-Abliterated",
    "messages": [
      { "role": "user", "content": "Brainstorm three approaches for a local coding assistant." }
    ],
    "stream": false,
    "options": {
      "temperature": 0.85,
      "num_ctx": 2048
    }
  }'
```

Python:

```python
from ollama import chat

response = chat(
    model="vatistasdim/Cipher-Abliterated",
    messages=[{"role": "user", "content": "Hello!"}],
)

print(response.message.content)
```

JavaScript:

```js
import ollama from "ollama";

const response = await ollama.chat({
  model: "vatistasdim/Cipher-Abliterated",
  messages: [{ role: "user", content: "Hello!" }],
});

console.log(response.message.content);
```

## Application Launch Examples

```bash
ollama launch claude --model vatistasdim/Cipher-Abliterated
ollama launch codex-app --model vatistasdim/Cipher-Abliterated
ollama launch openclaw --model vatistasdim/Cipher-Abliterated
ollama launch hermes --model vatistasdim/Cipher-Abliterated
ollama launch codex --model vatistasdim/Cipher-Abliterated
ollama launch opencode --model vatistasdim/Cipher-Abliterated
```

## Repository Contents

- `docs/model-card.md`: intended uses, runtime profile, limitations, and
  evaluation checklist.
- `docs/usage.md`: CLI, REST API, Python, JavaScript, and troubleshooting notes.
- `examples/`: small scripts for quick local tests.

This repository contains documentation and examples only. The model weights are
distributed through Ollama.

