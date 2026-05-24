# Cipher-Abliterated Model Card

## Overview

Cipher-Abliterated is a locally deployable assistant designed for flexible
reasoning, adaptive responses, and structured but more open conversational
behavior. It targets users who want a more dynamic model for experimentation,
creative work, coding, and research.

Source model page: https://ollama.com/vatistasdim/Cipher-Abliterated

## Intended Uses

- Advanced local AI experimentation.
- Creative ideation, writing, and brainstorming.
- Coding and technical workflows.
- Agent systems and local automation.
- Research and exploration tasks where flexible responses are useful.

## Runtime Profile

| Setting | Recommendation |
| --- | --- |
| Model | `vatistasdim/Cipher-Abliterated` |
| Temperature | 0.85 |
| Runtime context | 2048 tokens |
| Input type | Text |
| Deployment target | Local Ollama runtime |

The Ollama catalog lists a 128K context window for the published model entry.
For normal local use, start with `num_ctx: 2048` and increase only when a task
clearly needs a larger working context.

## Prompting Guidance

Cipher-Abliterated is tuned for flexibility, so strong task framing matters.
Give it the goal, audience, constraints, and output format.

Good prompt shape:

```text
Goal: brainstorm implementation options for an offline coding assistant.
Audience: experienced solo developer.
Return: a comparison table with complexity, risk, and first step.
Constraints: local-first, no cloud dependency.
```

For more controlled output, state the boundary explicitly:

```text
Keep the answer technical, concise, and formatted as Markdown bullets.
```

## Limitations

- Flexible behavior can produce broader or less conservative suggestions.
- Outputs should be reviewed before use in production systems.
- The model can make incorrect assumptions when the prompt omits context.
- It does not have live knowledge unless connected to tools or provided fresh
  context.
- Runtime speed depends on local hardware, quantization, and Ollama settings.

## Evaluation Checklist

Before relying on the model for a workflow, test it against representative
tasks:

- Creative ideation and rewrite prompts.
- Coding and debugging prompts.
- Structured JSON or Markdown output.
- Multi-turn instruction following.
- Long-context summarization if you plan to raise `num_ctx`.
- Safety and policy behavior for your application domain.

