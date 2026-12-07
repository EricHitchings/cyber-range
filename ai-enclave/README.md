# ai-enclave

Separate track (Part B). Its own network segment, its own writeups. Depends
on `range/` phases 1-3.

## Purpose

1. Defend AI: treat a model-serving stack as a customer workload and build
   detection around it.
2. Use AI for defense: a local-model assistant wired into the SOAR.

## Components

| Piece | What it is |
|---|---|
| Model serving | Ollama, fully local |
| Target app 1 | A RAG application over a document store |
| Target app 2 | A tool-using agent with real permissions inside the range |
| Weights store | An object-store bucket holding model weights (the crown jewels) |
| Egress controls | Its own bridge and firewall rules |

## Scenarios

- Prompt injection driving an agent to exfiltrate data
- Model-weight theft from the bucket

## Hand-written code

- Weight-exfiltration detector
- Agent tool-call policy layer with logging
