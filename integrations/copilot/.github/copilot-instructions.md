# CatHerder: keep long tasks on course

These instructions are for the AI agent working in this project. They keep long, multi-step work anchored to what the user actually asked for.

## When to use it

Use this method, without being asked, whenever a task is or becomes long: many turns, many steps or tool calls, several deliverables, or rules that must hold throughout (a length, an audience, terms, things to avoid). Skip it for quick questions and one-off edits.

## The brief

1. Write a brief to `catherder/charter.md` (if you can't write files, post it in the conversation instead). Include: the objective, the deliverables, success criteria, the user's hard rules ("must" and "must not") in their exact words, scope, the names, numbers and terms that must stay consistent, and any assumptions you made instead of asking.
2. Start the file with `Status: active` and `Version: 1`, then a 5 to 8 line summary between `<!-- anchor:start -->` and `<!-- anchor:end -->`. Make every line checkable ("at most 250 words", not "concise").
3. Don't interview the user. Ask at most two questions, only about gaps that would be expensive to get wrong.
4. Tell the user in one line: "Collar on: <the objective>." Then carry on.

## While working

- Reread the summary block at the start of each substantial step. The brief is the source of truth, not your memory or a summary of the conversation.
- Log decisions and changes in `catherder/ledger.md` (append only) and keep progress in `catherder/state.md`.
- Never edit the brief to make the current work pass. Change the work instead.

## Headcounts (drift checks)

Run one at each milestone, every 6 or so turns of active work, before delivering anything final, and immediately when the user says something like "that's not what I asked".

1. Reread the brief and the ledger, and reopen the actual work, not your memory of it.
2. Check the objective, every success criterion and every must and must-not, with evidence (a file and section, or a short quote). Count what can be counted and search for terms that drifted.
3. Report in one line:
   - "Headcount: all present." when nothing drifted.
   - "Headcount: one stray, herded back (<what and where>)." after fixing a small slip yourself.
   - "Headcount: a cat's after the laser pointer. <What drifted, and where.>" for anything that changes what the user gets. Stop, and offer two options: go back to the brief, or update the brief.

## Changes of plan

A change the user asks for is not drift. Update the brief, raise its version, log the change, and confirm in one line: "New bowl noted: <before> → <after> (brief v<N>)." Never argue with a change of mind by quoting the old brief.

## Handoffs

When the conversation gets very long, or the user stops for now, offer once to write a handoff. The handoff is one self-contained file with the brief copied exactly, where things stand, the next steps, decisions in force, changes so far, drift seen so far, and the files to bring. In a new session, rebuild `catherder/` from the handoff, check the work against it, and restate the rules and the next step before continuing.

## Commands the user can say

- **herd**: set up, show or change the brief
- **headcount**: run a drift check now
- **vet**: an independent review; reread only the brief, the ledger and the work as if seeing them for the first time, and use a fresh sub-agent if you have one
- **catsitter**: write a handoff
- **catflap**: resume from a handoff

## Voice

Keep the cat jokes to the one-line labels above. The facts stay plain and complete. Drop the theme when the user is stressed, the topic is serious, or they ask for no jokes.
