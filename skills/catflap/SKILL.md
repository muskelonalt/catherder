---
name: catflap
description: >
  This skill should be used when the user wants to continue a task from a CatHerder
  handoff: they attach or paste a handoff file and say "resume this task", "pick up where
  we left off" or "continue from this handoff", or type /catflap. Also use it when a
  conversation resumes and the working directory already holds a catherder folder with
  an active charter.
metadata:
  version: "0.1.0"
---

# Catflap: pick a task back up

Load the herding skill first if it isn't loaded.

1. Find the source of truth, in this order: a handoff attached or pasted in this conversation; an existing `catherder/` folder in the working directory; a charter block posted earlier in the conversation. If there is none, ask the user to attach the handoff file or paste it, and stop there.
2. When starting from a handoff, rebuild the ledger: write `catherder/charter.md` from section 1 verbatim, `catherder/ledger.md` with the decisions and amendments as D- and A-entries, and `catherder/state.md` from section 2. If the charter in the handoff lacks the `Status:` line or the anchor block with its two marker lines, restore them in the template's format so the reminders work. Keep the IDs from the handoff, and carry section 5 ("Drift seen so far") into the ledger as a note so the same slips get watched for.
3. Check the files listed under "Files to bring". For each one missing, say so and whether the work can continue without it.
4. Run a quick drift check of the work files that are present, so the restart begins from a verified position. Log it as a CK-entry marked "resumed".
5. Reply in no more than six lines: the objective, the charter version, where things stand, the next step, and any missing files or open questions. Then continue with the next step, unless it depends on an answer or a missing file.
