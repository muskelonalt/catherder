---
name: herd
description: >
  This skill should be used when the user wants to pin down a long task so it doesn't
  drift ("herd this task", "anchor this task", "set up a charter", "pin the brief", "keep these requirements
  for the whole task", "show me the brief", "what are we working toward?"), or types
  /herd. It creates, shows or updates the CatHerder task charter.
metadata:
  version: "0.1.0"
---

# Herd: pin down the brief

Create, show or update the task charter that CatHerder holds the work to. Load the herding skill first if it isn't loaded in this conversation; its `references/templates.md` has the formats.

## No active charter yet

This applies when the working directory has no `catherder/charter.md` with `Status: active`.

1. Build the charter from what the user typed with the request, the conversation so far and any attached files. Follow "Setting up the charter" in the herding skill: extract rather than interview, record assumptions instead of asking, and ask at most two questions, only about gaps that would be expensive to get wrong.
2. Write `catherder/charter.md`, `catherder/ledger.md` (header only) and `catherder/state.md`.
3. Reply with the anchor block, any assumption that matters, and the checkpoint cadence, in a few lines. Then continue the task, if one is in progress.

## Active charter exists

- **Nothing new given:** show the anchor block, the version, the last checkpoint verdict and the next step from `state.md`. Offer in one line to show the full charter.
- **Changes given:** apply them as an amendment (herding skill, "Amendments"): update the charter, bump the version, log an A-entry, and confirm in one line.
- **A different task given:** ask whether to archive the current one. On a yes, move the current files into `catherder/archive/<YYYY-MM-DD>-<short-name>/` and start fresh. Never overwrite an active charter without asking.

## Without file tools

Post the charter in the conversation as a block titled "CatHerder charter v<N>", and repost the anchor block at each checkpoint.
