---
name: catsitter
description: >
  This skill should be used when a long task needs to continue later or in a new chat
  ("write a handoff", "brief the catsitter", "this chat is getting long", "summarize so I can continue in a new
  chat", "save where we are", "I'll pick this up tomorrow"), or when the user types
  /catsitter. It writes a self-contained CatHerder handoff file with the charter,
  progress, decisions in force and lessons learned, so a fresh chat can resume without
  drift.
metadata:
  version: "0.1.0"
---

# Catsitter: hand the task over

A new chat starts with none of this conversation and none of this workspace's files, so the handoff has to stand on its own. Load the herding skill first if it isn't loaded; the handoff format is in its `references/templates.md`.

1. Run a drift check first (the headcount skill), so the handoff records a verified state rather than a hopeful one. Keep it quick if a check ran in the last few turns.
2. If there is no charter, build one from the conversation now and mark inferred items as assumptions. A handoff without the brief is where the next session's drift starts.
3. Write the handoff from the template to `catherder/catsitter.md`, or to the file name the user asked for:
   - the current charter, copied exactly from `charter.md`, including the two anchor marker lines (`<!-- anchor:start -->` and `<!-- anchor:end -->`), which the resume step and the reminders rely on;
   - the state: done, in progress, next steps in order, open questions;
   - every decision still in force, one line each, and every amendment (before → after);
   - drift seen so far and how it was corrected;
   - the files to bring, and how the user will get each one;
   - what the ledger doesn't hold: working-style preferences the user stated, things they rejected, ideas they floated but didn't decide.

   Keep it under about 1,500 words. List or link long material rather than pasting it.
4. Give the user the handoff as a file they can download, plus any work files that exist only in this workspace and are needed to continue. If files can't be sent, put the handoff in one fenced block they can copy.
5. In two lines, tell the user how to continue: start a new chat, attach the handoff (and the listed files), and say "resume this task". If they work in a Project, suggest adding the handoff to the project's files so any new chat there can pick it up.
