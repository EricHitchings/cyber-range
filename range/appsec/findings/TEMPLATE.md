# <short title>

| | |
|---|---|
| App and version | |
| File and line | |
| Bug class | |
| CWE | |
| Found by | Manual review / scanner / both |

## What the code does

Quote the smallest snippet that shows the flaw and say what it is meant to do.

## Why it is wrong

The root cause in one or two sentences.

## Exploitability

- **Reachable from:** unauthenticated / any user / admin only
- **Preconditions:**
- **What an attacker gains:**
- **What would stop it:** existing controls, if any
- **Verdict:** exploitable / exploitable with conditions / not exploitable, and why

## Proof

The exploit script in `../exploits/`, the command run, and the result.

## Fix

The code change that closes it.

## Semgrep rule

Path to the rule and its test file. Note any false positives found.

## Detection

Path to the Sigma rule. What the attack looks like in the logs, which log
source carries it, and what would evade the rule.
