# CatHerder templates

Copy these formats exactly. Keep the charter short enough to reread in a minute; the anchor block is the part reread most often.

Timestamps: use the current date and time when a clock is available (a time tool, or `date` in the shell); otherwise the date alone.

## charter.md

```markdown
# Task charter: <short task name>

Status: active
Version: 1 · <YYYY-MM-DD>
Checkpoint every: 6 prompts · at each milestone · before delivery

<!-- anchor:start -->
Objective: <one sentence: the outcome, for whom, and what "done" means>
Deliverable: <what, format, length, where it goes>
Must: <the two to four hardest requirements, separated by semicolons>
Must not: <hard exclusions>
Audience and voice: <who it is for; tone>
Out of scope: <tempting things not to do>
Canonical: <the two to four facts or terms most likely to drift>
<!-- anchor:end -->

## Objective
<Two to four sentences.>

User's words: "<the key sentence of the original request, verbatim>"

## Deliverables
| # | Deliverable | Format and length | Done when |
|---|---|---|---|
| 1 | | | |

## Success criteria
- SC1 <a testable criterion>

## Constraints
Must:
- M1 <requirement, in the user's exact words where they gave them>

Must not:
- N1 <exclusion>

## Scope
In: <...>
Out: <...>

## Audience, voice and format
<Who reads it, what they already know, tone, formatting rules.>

## Canonical facts and terms
| Item | Canonical form | Source |
|---|---|---|
| | | user, file, or D-00x |

## Assumptions (not confirmed by the user)
- AS1 <assumption>. Why it is reasonable: <...>. If wrong: <what changes>.

## Milestones
1. <milestone>
```

Field notes:

- `Status:` is `active`, `paused` or `done`. Only `active` makes the hook add reminders.
- `Checkpoint every:` starts with the number of user prompts between checks. Raise it for slow, careful tasks; lower it for fast-moving ones.
- Keep the anchor block to at most eight lines, each one checkable against the work. Keep the two `anchor` marker comments exactly as shown.

## ledger.md

```markdown
# Ledger: <short task name>
Append only, newest at the bottom. D = decision, A = amendment, CK = checkpoint.

## D-001 · Decision · <YYYY-MM-DD HH:MM>
Decision: <what was decided>
Why: <the reason, and options rejected>
By: user | Claude, approved by user | Claude, not yet reviewed
Affects: <charter items or sections>

## A-001 · Amendment · v1 → v2 · <YYYY-MM-DD HH:MM>
Change: <before> → <after>
Why: <reason>
Asked by: user
Invalidates: <finished work that needs redoing, or "nothing">

## CK-001 · Checkpoint · <YYYY-MM-DD HH:MM> · <after milestone 2 | cadence | before delivery | drift signal | after compaction | resumed | audit>
Verdict: ON COURSE | MINOR DRIFT | MAJOR DRIFT
Findings:
- <charter item>: <held | met | on track | slipping | at risk | broken>. <evidence: file and section, or a short quote>
Corrections: <what was fixed, or "none">
Next check: <milestone or prompt count>
```

Start every entry with `## ` and its ID so entries can be found and excerpted. When a decision is superseded, add a new D-entry that says "Supersedes D-00x"; do not edit the old one.

## state.md

```markdown
# State: <short task name>
As of <YYYY-MM-DD HH:MM> · charter v<N> · last check CK-<n>: <verdict>

Done:
- <item> (<file and section>)

In progress:
- <item>

Next, in order:
1. <step>

Open questions for the user:
- <question>

Files:
- <name>: <what it is>; <where it lives>
```

## handoff.md

```markdown
# Handoff: <short task name>
Written <YYYY-MM-DD HH:MM> · charter v<N> · <n> decisions in force · last check CK-<n>: <verdict>

To continue: start a new chat, attach this file and the files listed under "Files to bring", and say "resume this task".

## 1. Charter
<the current charter.md, verbatim>

## 2. Where things stand
<the current state.md body>

## 3. Decisions in force
- D-00x: <decision>. Why: <reason>.

## 4. Amendments so far
- A-00x (v1 → v2): <before> → <after>.

## 5. Drift seen so far
- <what drifted, where, and how it was corrected, so the next session watches for it>

## 6. Files to bring
- <file name>: <what it is>; <attached alongside this handoff | link | on the user's computer>

## 7. Notes for the next session
<Working-style preferences the user stated, things they rejected, ideas they floated but didn't decide.>
```
