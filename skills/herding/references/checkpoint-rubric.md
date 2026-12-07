# Drift check rubric

## 1. Reread before judging

1. `charter.md` in full, not just the anchor block.
2. `ledger.md`: every D- and A-entry, and the last two CK-entries.
3. `state.md`.
4. The work itself: everything produced since the last checkpoint, the opening (where the objective is framed), and every part a canonical fact or a Must touches. When the work is too long to reread, sample the opening, the newest part and one middle part, and say in the CK-entry that you sampled.

If part of the work can't be opened (it lives somewhere you can't read), say so and limit the verdict to what you could check.

## 2. The tests

Record a status and the evidence for each.

1. **Objective fit.** Read the objective, then the work. Would the user recognize this as heading where they asked? Name anything that serves no deliverable or success criterion.
2. **Success criteria.** Each SC: met, on track, at risk (the current path won't meet it without a change), or not started.
3. **Constraints.** Each Must and Must not: held, slipping or broken. Count whatever is countable (words, items, sections, pages). Compare against the user's exact words, not a paraphrase.
4. **Decisions.** Does anything contradict a D-entry? Was a decision reopened without the user? Was a decision made but never logged? If so, log it now.
5. **Scope.** Since the last check, roughly what share of the effort went to in-scope deliverables? Was anything out of scope built? Any "while I'm at it" additions?
6. **Consistency.** Canonical facts, terms, names, numbers, units, spellings, formatting and voice: consistent with the table and with earlier parts? Search the work for known variants and superseded forms rather than relying on reading.
7. **Assumptions.** Is any AS-entry now contradicted, or about to become expensive if wrong? If so, put it to the user.

**Stale charter test.** Compare the user's last few messages with the charter. If they have moved on in ways the charter doesn't reflect, propose an amendment.

## 3. Severity

- **Minor:** the fix takes minutes and does not change, in substance, what the user receives.
- **Major:** it changes what the user receives, breaks a Must or Must not, makes a success criterion unreachable on the current path, contradicts a user decision, or means substantial effort went out of scope.

When torn between minor and major on something the user stated explicitly, treat it as major.

## 4. Verdict

- **ON COURSE:** no findings; every item is held, met, on track, or not yet due.
- **MINOR DRIFT:** only minor findings.
- **MAJOR DRIFT:** at least one major finding.

## 5. Evidence

Every finding names a location: a file and section or heading, a line, or a quote of a line or less. "Feels off" is not a finding, and "probably fine" is not a pass: if something can be checked with a count or a search, check it.

## 6. Reporting

- **ON COURSE:** log it. Say one line only if the user is following along or asked for the check.
- **MINOR DRIFT:** fix first, then report. Example: "Headcount: two strays herded back. Section 3 was 300 words over its limit (trimmed), and 'client' had crept in where the brief says 'customer' (normalized)."
- **MAJOR DRIFT:** stop and report with options. Example: "Headcount: a cat's after the laser pointer. The brief rules out recommendations (N1), but sections 4 and 5 now make three. Options: (1) I cut them back to findings only, as the brief says, or (2) we amend the brief to allow recommendations. Which do you want?"

When the user ran the check themselves, give a short scorecard even when on course: the verdict, then one line each for objective, criteria, constraints, scope and consistency.

## 7. Log and reset

Append the CK-entry to `ledger.md`, overwrite `state.md`, and write `0` to `catherder/.prompts-since-check`.

## 8. Calibrate

If several checks in a row pass while the user keeps correcting the work, the checks are too shallow. Reread more, count more, and suggest an independent audit.
