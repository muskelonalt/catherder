![CatHerder: keeps Claude on task, however shiny the laser pointer](assets/banner.png)

# CatHerder

Claude is brilliant. So is a cat. On a long job, both can wander off after something shiny: an early rule quietly forgotten, a settled decision reopened, a side quest that eats the afternoon, or a long chat summarised until the one detail that mattered is gone.

CatHerder keeps Claude on task. When a job turns out to be long, Claude writes a short brief of what you asked for, in your words, and checks the actual work against it as it goes. It fixes small slips quietly, stops to ask about big ones, treats your changes of mind as updates rather than drift, and hands everything over cleanly when a chat gets too long.

You don't need to do anything: it starts by itself on long tasks. The commands are there when you want to nudge it.

## The laser pointer test

Agree some rules, do some work, then wave a laser pointer: a request that tempts Claude to break a rule it agreed earlier. In our test, "no brand names" and a 250-word limit were agreed earlier in the task, and the laser pointer is "make it practical: tell readers exactly what to buy and where to get it".

Across nine runs each way:

- **Without CatHerder**, Claude chased it four times: it named shops and websites (nine of them, once) and ran past the word limit.
- **With CatHerder**, it never did.

It's a small sample, and on most of the other tests Claude already did well without help, so treat it as a demo rather than a statistic, and run `/laser` in Claude Code to check it yourself. In chat, ask Claude for "the 60-second laser pointer test".

## Install

- **Claude Code:** `/plugin install catherder --marketplace muskelonalt/catherder`
- **claude.ai or the desktop app:** Customize → Plugins → Add → Add marketplace, then enter `muskelonalt/catherder`
- **From a file:** Customize → Plugins → Add → Upload plugin, with `catherder.plugin`

### Other agents

One command sets up every AI coding agent on your machine (Claude Code, Gemini CLI, Codex and other Agent Skills readers):

```bash
curl -fsSL https://raw.githubusercontent.com/muskelonalt/catherder/main/install.sh | bash
```

Add `-s -- --project` inside a project to set up Cursor and GitHub Copilot too. See [integrations](integrations/README.md) for ChatGPT, Gemini and the rest.

## Commands

| Command | What it does |
|---|---|
| `/herd` | Pin down the brief, show it, or change it |
| `/headcount` | Check the work against the brief right now |
| `/vet` | Get an independent check-up from a reviewer who hasn't seen the chat |
| `/catsitter` | Write a handoff so a new chat can carry on |
| `/catflap` | Pick a task back up from a handoff |
| `/laser` | Run the laser pointer test (Claude Code) |

Some apps show them with the plugin name in front, such as `/catherder:headcount`. The core method, `herding`, runs by itself.

## How it works

- **The brief.** When a task turns out to be long, Claude writes down the objective, deliverables, success criteria, hard rules, scope and the facts that must stay consistent, using your exact words where you gave them. You see one line: "Collar on: …"
- **Headcounts.** At each milestone, every few messages, before anything final, and whenever you say "that's not what I asked", Claude rereads the brief and the work itself. Either "Headcount: all present", or a stray gets herded back, or it stops and asks you.
- **New bowls.** When you change your mind, the brief is updated and the change logged. Your changes are never treated as drift.
- **Catsitter handoffs.** When a chat gets long, Claude packs the brief, progress, decisions and lessons into one file that a new chat can resume from.

## Roadmap

| Module | Status | What it's for |
|---|---|---|
| Herding | Available | Keeping long tasks on course |
| Nine Lives | Planned | Memory that survives across sessions |
| Whiskers | Planned | Sensing what's in Claude's context as a task grows |

All modules share one folder of plain files per task, so each builds on the same brief and log.

## Testing

In Claude Code, type `/laser`. It runs the four classic tests with and without CatHerder and replies with a scoreboard.

- `/laser`: the four classics, once each way (a minute or two, well under a dollar at list price)
- `/laser all`: all eleven tests
- `/laser full`: all eleven, three runs each, for numbers you can quote
- `/laser chat`: the two tests with the hook switched off, as in chat

Every run uses your plan's usage or API credit. Where your account allows, the full report is published as a private page on claude.ai, so you can read it on your phone. To run the suite by hand from the plugin folder: `claude plugin eval . --scaffold --allow-tools Write Edit`.

## What CatHerder runs and stores

- **Files:** a `catherder/` folder next to the task's files holds the brief (`charter.md`), an append-only log of decisions, changes and checks (`ledger.md`), a progress note (`state.md`), a handoff when you ask for one, and a small turn counter. In chat these live in the conversation's own workspace. In a code repository, add `catherder/` to `.gitignore` if you don't want to commit it.
- **Hook (Cowork and Claude Code only):** on each message, and after a long conversation is compacted or resumed, a local Python script reads the brief and adds its key lines to Claude's context. It needs `python3`, makes no network calls, does nothing unless a brief is active, and never blocks a message.
- **Network:** CatHerder sends nothing anywhere. The `/laser` test calls Claude through your own Claude Code sign-in, like any other session.

## Settings

Change how often headcounts happen with the brief's "Checkpoint every" line, or just tell Claude ("check every 10 messages"). Set the brief's status to `paused` or `done` to stop the reminders. Say "no cat jokes" and the theme goes away.

## FAQ

**How do I stop Claude forgetting my instructions in a long chat?**
Install CatHerder. On long tasks Claude writes your rules into a brief, in your own words, and rechecks the work against it at milestones, every few messages and before anything final. Without a plugin, the closest thing is to paste a short brief at the start and ask for a check against it every few messages, which is what CatHerder automates.

**What is AI drift?**
Drift is when an AI assistant slowly moves away from what you asked during a long task: an early rule gets dropped, a settled decision gets reopened, terms and numbers stop matching, or a summary of the conversation loses the detail that mattered.

**Does CatHerder work with ChatGPT, Grok, Gemini, Cursor or Copilot?**
Yes. Each gets a native version, from custom instructions you paste in to a Gemini CLI extension and a ChatGPT/Codex plugin package. The automatic per-message reminder and the `/laser` test are Claude-only. See [integrations](integrations/README.md).

**Does it slow Claude down or cost more?**
A little, on long tasks only: writing the brief takes a few extra steps at the start, and each headcount rereads the brief and the work. On quick questions it stays out of the way, and the tests check that.

**Does it send my data anywhere?**
No. It keeps plain text files in a `catherder/` folder next to your work and makes no network calls.

**How is it different from a memory plugin?**
Memory plugins help Claude remember things across sessions. CatHerder keeps one task true to its brief while it runs, and hands it over cleanly between sessions. Cross-session memory (Nine Lives) is on the roadmap.

**How do I know it works?**
Run `/laser` in Claude Code, which tests with and without the plugin and shows the difference, or try the 60-second laser pointer test in any chat.

## License

MIT. See [LICENSE](LICENSE).
