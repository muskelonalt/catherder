---
name: vet
description: >
  This skill should be used when the user wants an independent, fresh-eyes check that a
  long task hasn't drifted ("take it to the vet", "get a second opinion on this", "audit this against the
  brief", "have someone else check it", "independent review before I send this"), or
  types /vet. A fresh reviewer that has not seen the conversation checks the work
  against the charter and the decision log.
metadata:
  version: "0.1.0"
---

# Vet: an independent check-up

An audit is a drift check by a reviewer who hasn't seen the conversation, so the work isn't grading itself. The user asking for this skill is the request to start a sub-agent. Load the herding skill first if it isn't loaded.

1. Make sure an active charter exists; if not, offer to anchor the task first, as the headcount skill does.
2. Collect the paths: `catherder/charter.md`, `catherder/ledger.md`, `catherder/state.md`, and every work file in scope. Give the reviewer nothing else: no summary of the conversation, no assessment of your own, no hint of what you suspect.
3. If you can start a sub-agent, start a fresh general-purpose one and give it the brief from `references/auditor-brief.md` in the herding skill, with the paths filled in.
4. If you can't start sub-agents, do a cold read yourself: reread only the charter, the ledger and the work as if seeing them for the first time, follow the same brief, and tell the user this was a self-audit, not an independent one.
5. Verify each finding against the work before relaying it, since reviewers make mistakes too. Tell the user the verdict, the findings you confirmed, any you disagree with and why, and the corrections you propose. Fix confirmed minor drift right away; on major drift, offer the two options as in a drift check.
6. Log a CK-entry marked "audit, independent" or "audit, self", overwrite `state.md`, and write `0` to `catherder/.prompts-since-check`.
