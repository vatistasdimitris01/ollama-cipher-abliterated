import os
import sys

from ollama import chat


MODEL = os.getenv("OLLAMA_MODEL", "vatistasdim/Cipher-Abliterated")
PROMPT = " ".join(sys.argv[1:]) or "Hello! Brainstorm three useful local AI workflows."

response = chat(
    model=MODEL,
    messages=[{"role": "user", "content": PROMPT}],
    options={"temperature": 0.85, "num_ctx": 2048},
)

print(response.message.content)

