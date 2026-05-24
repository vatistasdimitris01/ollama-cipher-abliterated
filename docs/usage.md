# Cipher-Abliterated Usage Guide

## Install

Install Ollama from https://ollama.com/download, then pull the model:

```bash
ollama pull vatistasdim/Cipher-Abliterated
```

Run an interactive chat:

```bash
ollama run vatistasdim/Cipher-Abliterated
```

## REST API

Make sure the Ollama service is running:

```bash
ollama serve
```

Call the chat endpoint:

```bash
curl http://localhost:11434/api/chat \
  -d '{
    "model": "vatistasdim/Cipher-Abliterated",
    "messages": [
      { "role": "user", "content": "Brainstorm three UX patterns for a local AI dashboard." }
    ],
    "stream": false,
    "options": {
      "temperature": 0.85,
      "num_ctx": 2048
    }
  }'
```

## Python

Install the Python client:

```bash
pip install ollama
```

Run:

```python
from ollama import chat

response = chat(
    model="vatistasdim/Cipher-Abliterated",
    messages=[
        {"role": "user", "content": "Create a research checklist for an AI tool."}
    ],
)

print(response.message.content)
```

## JavaScript

Install the JavaScript client:

```bash
npm install ollama
```

Run:

```js
import ollama from "ollama";

const response = await ollama.chat({
  model: "vatistasdim/Cipher-Abliterated",
  messages: [
    { role: "user", content: "Create a research checklist for an AI tool." },
  ],
});

console.log(response.message.content);
```

## Recommended Options

Use these as a baseline:

```json
{
  "temperature": 0.85,
  "num_ctx": 2048
}
```

Raise `num_ctx` only when the task needs more context, since larger contexts can
increase memory use and latency.

## Troubleshooting

If Ollama cannot find the model:

```bash
ollama pull vatistasdim/Cipher-Abliterated
ollama list
```

If the API call fails, confirm the local service is reachable:

```bash
curl http://localhost:11434/api/tags
```

If responses are too loose for the task, lower temperature or add stricter
instructions for format, tone, and acceptance criteria.

