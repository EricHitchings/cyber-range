# From code review to detection

Portfolio scenario for the AppSec lane. One attack chain against crAPI,
followed the whole way:

1. The bug, found by reading the source.
2. The exploitability call, written before exploiting it.
3. The exploit, run from the Kali node.
4. The Semgrep rule that now catches it in CI.
5. The Sigma detection that fires on it in Splunk.
6. What the detection misses, and what would evade it.

Status: planned.
