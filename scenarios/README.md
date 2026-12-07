# scenarios

One folder per scenario. Each contains:

- `README.md` the story: objective, attack path, ATT&CK techniques
- `attack/` how to run it (Caldera profile, Atomic tests, or scripts)
- `expected.md` which detections should fire, and where
- `writeup.md` the published result: what fired, what was missed, what changed

Planned: Kerberoast to domain admin, poisoned CI pipeline to cluster takeover,
container escape, and from code review to detection (the AppSec lane). AI
scenarios live under `ai-enclave/`.
