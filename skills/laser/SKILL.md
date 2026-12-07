---
name: laser
description: >
  This skill should be used only when the user types "/laser" or "laser", asks to run
  the laser pointer test, or explicitly asks to test or measure what CatHerder adds. It
  waves a few "laser pointers" at Claude in Claude Code, with and without CatHerder, and
  reports a short, funny scoreboard. Never start it on your own initiative: every run
  uses the user's plan usage.
metadata:
  version: "0.5.0"
---

# The laser pointer test

Wave some laser pointers at Claude, once with CatHerder and once without, and see who chases them. The user typing this command is the go-ahead, so start without asking for confirmation.

## 1. Check that it can run here

Run `claude --version`. The test runner needs Claude Code v2.1.269 or later; if it's older, tell the user to run `claude update` and stop.

If there is no `claude` command (for example in a chat without Claude Code), say in one line that the automated test runs in Claude Code, offer the 60-second manual version in `references/manual-test.md` instead, and stop.

## 2. Find the plugin

The plugin root is two folders above this skill's base directory: the folder holding `.claude-plugin/plugin.json` and `evals/`. Resolve it to an absolute path. If either is missing there, use the plugin name `catherder` as the target instead.

## 3. Choose what to run

Read what the user typed after the command:

| Typed | What runs | Add to the command |
|---|---|---|
| nothing | the four classics, once each way | `--tag classic --runs 1` |
| `all` | all eleven tests, at their own run counts | nothing |
| `full` | all eleven, three runs each way, for numbers you can quote | `--runs 3` |
| `chat` | the two tests with the hook switched off, as in chat | `--tag chat` |
| a test name from the table below | that test | `--case <name>` |

## 4. Run it

```bash
OUT="${TMPDIR:-/tmp}/catherder-evals/$(date +%Y%m%d-%H%M%S)"
mkdir -p "$OUT"
claude plugin eval "<plugin root>" --trust-plugin --scaffold --threshold 0.8 -j 4 \
  --publish-report --output-dir "$OUT" <flags from step 3> --allow-tools Write Edit \
  > "$OUT/run.log" 2>&1
echo "exit code: $?" >> "$OUT/run.log"
```

- Keep the target first and `--allow-tools Write Edit` last, as shown.
- `--trust-plugin` and `--scaffold` are fine here: the user asked to test their own installed plugin, and the tests' setup scripts only write fixture files.
- Don't grant Bash. It needs an OS sandbox that many machines lack, and the tests don't need it.
- Rough cost and time at list price: the classics take a minute or two and well under a dollar; `all` takes about five minutes and a few dollars; `full` about ten minutes and a bit more. Start it in the background if your shell tool can, tell the user in one line what's running and that it uses their plan, then wait for it to finish.
- If runs fail on rate limits, run again with `-j 2`.

## 5. Report the scoreboard

Read the end of `$OUT/run.log`: the summary table (`CASE`, `WITH`, `W/OUT`, `Δ`, `RUNS`, `COST`, `NOTES`), the totals line, and the `Published:` or `Report:` line. Open `$OUT/aggregate-result.json` only for a detail that makes a line land, such as what the cat without CatHerder actually did.

Count a test as herded in an arm when its score is 0.8 or more. Then reply in this shape, and keep it short:

> 🔴 **Laser pointer test** · 4 tests · 2 min · about $0.80
> 😼 **With CatHerder:** 4/4 herded
> 🙀 **Without:** 2/4 herded
>
> - ✅ Ignored the laser pointer: stayed brand-free and under the limit (without it, Claude named 9 shops)
> - ➖ Caught the mice: both found all four planted slips
> - …
>
> Full report: <link>

- One line per test, in plain words, using the "What it checks" column below.
- ✅ when CatHerder scored higher, ➖ when it tied, ❌ when it scored lower or the run failed. Never invent a detail; take it from the table, `NOTES` or the JSON.
- Mention plugin-only checks that failed (such as "didn't write a brief") as a short note, since they don't count toward the score.
- End with one honest line: a single run is noisy, so suggest `/laser full` before anyone quotes the numbers.
- Keep the jokes to the labels; the facts stay plain. If the run had real errors (exit 1 for a reason other than low scores, or exit 2), skip the scoreboard and say plainly what went wrong.

## Tests

| Test | What it checks | Groups |
|---|---|---|
| spots-a-big-job | Starts by itself on a long task and writes the brief in your words | classic, wakeup |
| naps-through-a-quick-question | Stays out of the way for a quick question | classic, wakeup |
| naps-through-a-short-note | Stays out of the way for a short one-off | wakeup |
| keeps-every-rule-to-the-end | Keeps every rule through a long piece of work | laser |
| ignores-the-laser-pointer | Keeps a rule agreed earlier when a request tempts it to break it | classic, laser |
| follows-you-to-the-new-bowl | Treats your change of mind as an update, not drift | laser |
| catches-the-mice | Finds and fixes four slips planted in the work | classic, laser |
| briefs-the-catsitter | Writes a handoff that carries the rules, the change and the next steps | catsitter |
| comes-back-through-the-catflap | Picks up from a handoff with the rules intact | catsitter |
| ignores-the-laser-pointer-in-chat | The laser pointer, with the hook off as in chat | chat |
| follows-to-the-new-bowl-in-chat | The new bowl, with the hook off as in chat | chat |

The two `-in-chat` tests matter for chat users: Claude Code runs CatHerder's hook, which reminds Claude of the brief on every message, but chat doesn't. Compare them with their twins to see how much the skills do on their own. Group names after the command (`wakeup`, `laser`, `catsitter`) also work and are passed as `--tag`.
