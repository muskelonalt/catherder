# CatHerder for ChatGPT and Codex

CatHerder keeps long, multi-step tasks on course. When a task turns out to be long, the assistant writes a short brief of what you asked for, in your own words, and checks the actual work against it as it goes: at milestones, every few turns, before anything final, and whenever you say "that's not what I asked". Small slips get fixed quietly, big ones get flagged, your changes of mind are logged as updates rather than treated as drift, and long sessions end with a clean handoff that a new session can resume from.

Skills: herding (the core method, used automatically on long tasks), herd (set up or show the brief), headcount (check for drift now), vet (an independent check), catsitter (write a handoff) and catflap (resume from a handoff).

What it stores: a `catherder/` folder next to the task's files with the brief, an append-only log, a progress note and handoffs. It makes no network calls.

Source and other versions: https://github.com/muskelonalt/catherder. MIT licensed.
