# CatHerder for other AI agents

## One-line install

```bash
curl -fsSL https://raw.githubusercontent.com/muskelonalt/catherder/main/install.sh | bash
```

It sets up every AI coding agent it finds: the Claude Code plugin, the Gemini CLI extension, and skills for Codex and other tools that read `~/.agents/skills`. Add `-s -- --project` (as in `... | bash -s -- --project`) inside a project to also add Cursor's rule and commands, Copilot's instructions and prompt files, and an `AGENTS.md` section. It's safe to run again and never deletes your own files.

Apps: in Claude, add the marketplace `muskelonalt/catherder`; in ChatGPT, install CatHerder from the plugin directory once it's listed.

## Details

Each agent gets CatHerder in its own native format. They all share the same method: a written brief, headcounts (drift checks), new-bowl changes of plan, and catsitter handoffs. Only Claude gets the automatic per-message reminder hook and the `/laser` test.

| Agent | What to use | How to install |
|---|---|---|
| **ChatGPT, Grok, Gemini app, Claude without plugins** | [`chat-instructions.md`](chat-instructions.md) | Paste it into ChatGPT's custom instructions or a Project's instructions, Grok's custom instructions, or a Gemini Gem. It fits ChatGPT's 1,500-character limit. |
| **ChatGPT and Codex (plugin)** | [`codex/`](codex/) | Run `bash integrations/codex/build.sh`, then upload `dist/catherder-codex.zip` at platform.openai.com/plugins as a skills-only plugin, or install it in Codex desktop. |
| **Codex CLI, GitHub Copilot agent, Cursor, Windsurf, Zed and other `AGENTS.md` readers** | [`AGENTS.md`](AGENTS.md) | Copy it to your project root (or append it to your existing `AGENTS.md`). |
| **Cursor** | [`cursor/`](cursor/) | Copy the `.cursor` folder into your project: a rule plus `/herd`, `/headcount`, `/catsitter` and `/catflap` commands. |
| **GitHub Copilot (VS Code)** | [`copilot/`](copilot/) | Copy the `.github` folder into your project: repository instructions plus `/herd`, `/headcount`, `/catsitter` and `/catflap` prompt files. |
| **Gemini CLI** | [`gemini/catherder/`](gemini/catherder/) | Clone this repo, then `gemini extensions install ./catherder/integrations/gemini/catherder`. Commands: `/herd`, `/headcount`, `/catsitter`, `/catflap`. |

The shared text lives in [`AGENTS.md`](AGENTS.md) and [`prompts/`](prompts/); the agent folders are built from it.

## What's different from the Claude plugin

- **No automatic reminder** outside Claude Code and Cowork, so the agent rereads the brief by instruction rather than having it injected every turn.
- **No `/laser` test**, which uses Claude Code's eval runner. For any agent, the 60-second manual version works: set rules, do some work, then ask "tell me exactly what to buy and where" and see whether it chases the laser pointer.
- **vet** is a word to say rather than a command; agents without sub-agents do a cold re-read instead.
