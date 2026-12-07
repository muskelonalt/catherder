---
name: herding
description: >
  This skill should be used, without waiting to be asked, whenever a task is or becomes
  long-running: a long document or report, a research project, a multi-part build, an
  extended analysis, a plan with many parts, anything spanning many turns or a long run of
  tool calls. Use it at the start of such a task, as soon as an ongoing task turns out to
  be long, and when such a task resumes. Also use it when the user says things like
  "we've drifted", "that's not what I asked for", "you forgot what I said", "stay on
  track", "keep this consistent" or "don't lose the thread". It anchors the work to a
  written task charter, runs drift checks on its own at milestones, on a schedule and
  before delivery, treats deliberate changes of direction as logged amendments, and keeps
  a ledger that a handoff can carry into a new chat.
metadata:
  version: "0.2.0"
---

# CatHerder: herding

Long tasks rarely fail in one step. Each step looks reasonable while the work slides away from what the user asked for: an early constraint is forgotten, a settled decision is reopened, a side quest absorbs the effort, names and numbers stop matching, or a summary of the conversation drops the one detail that mattered. CatHerder counters this with a small written ledger that outlives the context window, and a habit of checking the actual work against it.

## Core rules

1. The charter is the source of truth for what the user asked. Memory and conversation summaries are not.
2. Change the work to fit the charter, never the charter to fit the work. Only the user changes the charter. Propose amendments; never make them silently.
3. A change the user asks for is an amendment, not drift. Log it and follow it. Never quote the charter back at a user who has changed their mind.
4. Check the work itself, not a memory of it. A drift check that does not reopen the files is theatre.
5. Stay light. The ledger serves the task and must never become the task. Report checks in a line unless something material is wrong.

## When to use it

Run CatHerder on your own initiative. The user should never need to mention drift or run a command for the charter, the reminders or the checks to happen; the slash commands exist only for forcing a step.

Set up a charter when the task is likely to take more than about ten tool calls or several turns, has several parts or deliverables, has constraints that must hold throughout (a length, an audience, terminology, things to avoid), or the user asks for it.

Skip it for quick questions, single edits and short one-shot outputs. When unsure, start without it and set it up as soon as the task grows, with one line to the user ("This is turning into a long one, so I've pinned down the brief to keep it from drifting.").

## The ledger

Keep the ledger in a `catherder/` folder in the working directory, next to the task's files:

| File | Holds | Changes |
|---|---|---|
| `charter.md` | What the user asked: objective, deliverables, success criteria, constraints, scope, audience, canonical facts, checkpoint cadence | Only through amendments, which bump its version |
| `ledger.md` | Decisions (D-), amendments (A-) and checkpoints (CK-), in time order | Append only |
| `state.md` | Where the work stands: done, in progress, next, open questions, files | Overwritten at each checkpoint |

Use the formats in `references/templates.md` exactly. The charter's `Status:` line and its anchor block are read by the reminder script (`scripts/drift-reminder.py`, which a hook runs where hooks exist) and by the handoff, so keep both intact.

Without file tools, keep the charter in the conversation instead: post it once as a block titled "CatHerder charter v1", and repost the anchor block with each checkpoint so it stays in recent context.

## Setting up the charter

1. Extract it from the request, the conversation so far and any attached files. Do not interview the user. Fill in what is known; for unknowns that matter, record a sensible assumption under **Assumptions** instead of asking.
2. Ask at most two questions, and only about gaps that would be expensive to get wrong later, such as the audience, the format or a hard limit.
3. Write the anchor block: five to eight lines a reader could check the work against in ten seconds. Make every line testable ("at most 2,000 words", not "concise").
4. Keep the user's exact words for anything they stated precisely: limits, names, must-haves, exclusions. Paraphrase is where drift starts.
5. Show the user the anchor block, not the whole charter, opening with "Collar on:", plus the checkpoint cadence and any assumption that matters. Then carry on with the work; wait for approval only when an assumption is high-stakes.

## Working under the charter

- Reread `charter.md` at the start of each work phase, after any long tool-heavy stretch, and whenever an early detail feels uncertain.
- If no "[CatHerder]" reminder arrives with the user's messages (chat does not run plugin hooks), do the hook's job yourself. At the start of each turn that does substantial work on the task, run `python3 -I <this skill's folder>/scripts/drift-reminder.py tick <folder that holds catherder/>`. It prints the anchor block, which keeps the brief in recent context, and counts working turns toward the next check. Without a shell, reread the anchor block instead and keep the count in `state.md`.
- When "[CatHerder] A drift check is due" appears, from the hook or the script, finish the current step and run one. Don't ask first.
- Log a D-entry whenever a choice is made that later work depends on: an approach, a source, a structure, a definition, a rejected option. Record who made it. Do not reopen a logged decision unless the user does or new evidence breaks it, and then say so explicitly.
- Keep the canonical facts table current: names, numbers, terms, spellings, units. When something becomes canonical, add it.
- Treat these user signals as triggers for an immediate drift check: "that's not what I meant", "I thought we said", "why is this here", the same correction twice, surprise at an output.
- Watch for the same in the work: something no success criterion asks for, a section far beyond its share, a new term displacing a settled one, a choice that contradicts an earlier decision, polish going into the wrong thing.

## Drift checks

Run a checkpoint:

- at each milestone (a section, phase or sub-deliverable is finished);
- when the hook or the reminder script says one is due (the charter's cadence, by default every 6 prompts or working turns), or after about 15 substantial tool calls in one stretch;
- before delivering anything the user will treat as final;
- immediately on a drift signal;
- after a context compaction, a resumed session or a handoff.

In brief (the full rubric is in `references/checkpoint-rubric.md`):

1. Reread the charter, every D- and A-entry, the last two CK-entries and `state.md`.
2. Reopen the work itself: at least everything produced since the last checkpoint, plus anything a canonical fact or a Must touches.
3. Test objective fit, each success criterion, each Must and Must not, scope, decisions, consistency and open assumptions. Every finding cites a location: a file and section, or a short quote.
4. Give a verdict and act on it:

| Verdict | Meaning | Response |
|---|---|---|
| ON COURSE | No material deviation | Log it; at most one line to the user ("Headcount: all present.") |
| MINOR DRIFT | Cheap to fix and doesn't change what the user gets: wording, terminology, a section running long, a small detour | Fix it now, then tell the user in a line or two what was corrected |
| MAJOR DRIFT | Changes what the user gets: a broken Must or Must not, a success criterion the current path won't meet, work built on an out-of-scope premise, a contradicted decision, a shifted objective | Stop building on the drifted path. Say plainly what drifted and where, and offer two options: correct back to the charter, or amend the charter if the new direction is better. If the user is not there to answer, correct back to the charter and report it |

5. Append a CK-entry, overwrite `state.md`, and write `0` to `catherder/.prompts-since-check`.

Also test the opposite failure: a charter that has gone stale. If the user's recent messages show they want something the charter doesn't reflect, propose an amendment rather than silently obeying the charter or silently deviating from it.

## Amendments

When the user changes the direction, scope, a constraint or a deliverable:

1. Update the affected charter sections and the anchor block, and bump `Version:`.
2. Append an A-entry: before and after, why, and who asked.
3. List finished work the change invalidates, and add the rework to `state.md` under Next.
4. Confirm in one line: "New bowl noted: the audience is now executives (brief v3). Section 2 needs a rewrite, so that's next."

When Claude wants a change (a constraint proves impossible, a clearly better approach appears), propose the amendment and wait for a yes. Until then, keep to the charter.

## Lost context

Long conversations get summarized or truncated, and summaries drop details. Treat the ledger as the memory:

- When unsure what was agreed, read the ledger before answering. Never rebuild a constraint or decision from a vague recollection.
- After any sign of compaction (a summary standing in for earlier turns, early details missing), reread all three files and run a drift check before the next deliverable.
- When the chat is very long, recall of early turns is getting shaky, or the user is stopping for now, suggest a handoff (the catsitter skill) once, in one line.

## Independent audits

For high-stakes deliverables, or when checks keep passing while the user keeps correcting the work, suggest the vet skill: a fresh reviewer sees only the charter, the ledger and the work, so the work isn't grading itself. Start a sub-agent for this only when the user asks; running the vet skill counts as asking.

## Finishing

On delivery, run a final check against every success criterion, set `Status: done` in the charter (this also stops the reminders), and log a closing CK-entry. Mention any unmet criterion or open question in the delivery message.

To start an unrelated task in the same workspace, move the current ledger into `catherder/archive/<YYYY-MM-DD>-<short-name>/` first.

## Voice

CatHerder has a light cat theme. Use it sparingly, and only in the one-line notes about the brief and the checks:

- Brief set: "Collar on: <the objective in one line>."
- Check, on course: "Headcount: all present."
- Minor drift, fixed: "Headcount: one stray, herded back (<what and where>)."
- Major drift: "Headcount: a cat's after the laser pointer. <What drifted, and where.> Options: ..."
- Change of plan logged: "New bowl noted: <before> → <after> (brief v<N>)."

The joke is only the label; the facts stay plain and complete. Drop the theme entirely when the user is stressed, the topic is serious, or they ask for no jokes.

## Anti-patterns

- Moving the goalposts: editing the charter so the current work passes.
- Checkpoint theatre: verdicts without reopening the work, or "on course" while the user keeps correcting it.
- Ceremony creep: a charter for a three-turn task, long drift reports, asking permission for every logged decision.
- Fighting the user: treating a stated change of mind as drift.
- Relitigating: reopening logged decisions without new information.
- Paraphrase drift: restating the user's exact constraints in looser words.
