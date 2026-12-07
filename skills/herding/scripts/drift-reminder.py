#!/usr/bin/env python3
"""CatHerder reminder: keeps Claude anchored to the active task charter.

Used two ways.

As a plugin hook, in apps that run hooks (Cowork, Claude Code):
  prompt    UserPromptSubmit. Adds the charter's anchor block to Claude's context and,
            once enough prompts have passed since the last drift check, a nudge to run one.
  reanchor  SessionStart (compact|resume). After a compaction or a resumed session, adds
            the full charter, the current state, every decision and amendment, and the
            last two checkpoints, because conversation summaries tend to drop exactly those.

Run by Claude itself where hooks don't run (chat):
  tick [folder]  Same output as "prompt", counting working turns instead of prompts.
                 Reads no input. Looks for catherder/ in the folder given, or the current
                 one, and says so when there is no active charter.

The hook modes are silent unless <working dir>/catherder/charter.md exists with
"Status: active". Nothing here ever blocks the user: errors are swallowed and the exit
code is always 0.

The test suite sets EVAL_CATHERDER_NO_HOOK=1 to switch the hook modes off, so it can
measure how the plugin behaves where hooks don't run, as in chat.
"""

import json
import os
import re
import sys

LEDGER_DIR = "catherder"
COUNTER_FILE = ".prompts-since-check"
DEFAULT_CADENCE = 6
MAX_ANCHOR_LINES = 12
RECENT_CHECKPOINTS = 2
MAX_REANCHOR_CHARS = 16000


def read_text(path):
    try:
        with open(path, encoding="utf-8") as handle:
            return handle.read()
    except (OSError, UnicodeDecodeError):
        return ""


def emit(text):
    sys.stdout.buffer.write((text + "\n").encode("utf-8"))
    sys.stdout.flush()


def find_ledger(payload):
    """Locate catherder/ in the session's working directory."""
    for base in (payload.get("cwd"), os.environ.get("CLAUDE_PROJECT_DIR"), os.getcwd()):
        if isinstance(base, str) and base:
            ledger = os.path.join(base, LEDGER_DIR)
            if os.path.isfile(os.path.join(ledger, "charter.md")):
                return ledger
    return None


def field(text, name):
    """Value of a 'Name: value' line, tolerating markdown emphasis or list marks."""
    pattern = r"^[ \t>*_-]*" + re.escape(name) + r"[ \t*_]*:[ \t*_]*(.*?)[ \t*_]*$"
    match = re.search(pattern, text, re.MULTILINE | re.IGNORECASE)
    return match.group(1).strip() if match else ""


def anchor_lines(charter):
    match = re.search(
        r"<!--\s*anchor:start\s*-->(.*?)<!--\s*anchor:end\s*-->",
        charter,
        re.DOTALL | re.IGNORECASE,
    )
    if not match:
        return []
    lines = [line.rstrip() for line in match.group(1).splitlines() if line.strip()]
    return lines[:MAX_ANCHOR_LINES]


def cadence(charter):
    match = re.search(r"\d+", field(charter, "Checkpoint every"))
    value = int(match.group(0)) if match else DEFAULT_CADENCE
    return value if value > 0 else DEFAULT_CADENCE


def bump_counter(ledger):
    path = os.path.join(ledger, COUNTER_FILE)
    try:
        count = int(read_text(path).strip() or "0")
    except ValueError:
        count = 0
    count += 1
    try:
        with open(path, "w", encoding="utf-8") as handle:
            handle.write(str(count))
    except OSError:
        pass
    return count


def ledger_entries(text):
    """Split ledger.md into its '## ' entries, oldest first."""
    return [part.strip() for part in re.split(r"(?m)^(?=## )", text) if part.startswith("## ")]


def prompt_context(ledger, charter, unit):
    lines = [
        "[CatHerder] Active task charter (catherder/charter.md, version %s). "
        "Hold the work to it:" % (field(charter, "Version") or "unknown")
    ]
    lines += anchor_lines(charter) or ["(No anchor block found: reread catherder/charter.md.)"]
    lines.append(
        "If the user's message changes any of this, it is an amendment, not drift: "
        "follow it, update the charter and log it."
    )
    count = bump_counter(ledger)
    if count >= cadence(charter):
        lines.append(
            "[CatHerder] A drift check is due (%d %s since the last one). "
            "Run one at the next natural break." % (count, unit)
        )
    return "\n".join(lines)


def reanchor_context(ledger, charter):
    parts = [
        "[CatHerder] The context was just compacted or resumed. Summaries tend to drop "
        "constraints and decisions, so the files below are the source of truth for this "
        "task: follow them over the summary, and run a drift check before the next deliverable.",
        "=== catherder/charter.md ===\n" + charter.strip(),
    ]
    state = read_text(os.path.join(ledger, "state.md")).strip()
    if state:
        parts.append("=== catherder/state.md ===\n" + state)
    entries = ledger_entries(read_text(os.path.join(ledger, "ledger.md")))
    checks = [i for i, entry in enumerate(entries) if entry.startswith("## CK-")]
    keep = set(checks[-RECENT_CHECKPOINTS:])
    selected = [
        entry
        for i, entry in enumerate(entries)
        if i in keep or re.match(r"## (D|A)-", entry)
    ]
    if selected:
        parts.append(
            "=== catherder/ledger.md: decisions, amendments and latest checks ===\n"
            + "\n\n".join(selected)
        )
    text = "\n\n".join(parts)
    if len(text) > MAX_REANCHOR_CHARS:
        text = (
            text[:MAX_REANCHOR_CHARS]
            + "\n\n[CatHerder] Truncated here; read the files in catherder/ for the rest."
        )
    return text


def main():
    args = sys.argv[1:]
    mode = args[0] if args else "prompt"
    if mode != "tick" and os.environ.get("EVAL_CATHERDER_NO_HOOK"):
        return
    if mode == "tick":
        payload = {"cwd": args[1] if len(args) > 1 else os.getcwd()}
    else:
        try:
            payload = json.loads(sys.stdin.read() or "{}")
        except ValueError:
            payload = {}
        if not isinstance(payload, dict):
            payload = {}
    ledger = find_ledger(payload)
    charter = read_text(os.path.join(ledger, "charter.md")) if ledger else ""
    if not field(charter, "Status").lower().startswith("active"):
        if mode == "tick":
            emit(
                "[CatHerder] No active charter here (looked for catherder/charter.md "
                "with 'Status: active'). Set one up if this task is long."
            )
        return
    if mode == "reanchor":
        emit(reanchor_context(ledger, charter))
    elif mode == "tick":
        emit(prompt_context(ledger, charter, "working turns"))
    else:
        emit(prompt_context(ledger, charter, "prompts"))


if __name__ == "__main__":
    try:
        main()
    except Exception:  # a reminder must never break the user's session
        pass
    sys.exit(0)
