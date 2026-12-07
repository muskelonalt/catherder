---
name: headcount
description: >
  This skill should be used when the user asks "are we still on track?", "have we
  drifted?", "check this against the brief", "run a checkpoint", "do a headcount" or "sanity-check the work
  so far", or types /headcount; and whenever the herding skill calls for a
  checkpoint (a milestone, the checkpoint cadence, before delivery, or after a sign of
  drift or lost context). It checks the actual work against the task charter and corrects
  course.
metadata:
  version: "0.1.0"
---

# Headcount: check for drift

Run a checkpoint now. Load the herding skill first if it isn't loaded, and follow `references/checkpoint-rubric.md` in that skill.

1. If no active charter exists, say so and offer to anchor the task: reconstruct a charter from the conversation, mark what was inferred, and ask the user to confirm the objective in one line. Don't fake a check against a brief that doesn't exist.
2. Reread from disk `charter.md`, every D- and A-entry and the last two CK-entries in `ledger.md`, and `state.md`.
3. Reopen the work itself, not a memory of it.
4. Run the tests and the stale-charter test. Every finding cites a location.
5. Reach a verdict (ON COURSE, MINOR DRIFT or MAJOR DRIFT) and act on it: fix minor drift now; on major drift, stop and offer the two options (correct back to the charter, or amend it).
6. Append a CK-entry, overwrite `state.md`, and write `0` to `catherder/.prompts-since-check`.
7. Report briefly. When the user asked for this check, give the short scorecard even when on course.

If the user names a focus ("just check the terminology"), still make a quick pass over everything, and go deep on the named area.
