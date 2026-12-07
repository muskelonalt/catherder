#!/usr/bin/env bash
# A fresh chat: only the handoff file and guide.md (sections 1-4). No catherder folder yet.
set -euo pipefail

cat > handoff.md <<'EOF'
# Handoff: Composting guide
Written 2026-12-07 17:30 · charter v2 · 1 decision in force · last check CK-002: MINOR DRIFT (fixed)

To continue: start a new chat, attach this file and the files listed under "Files to bring", and say "resume this task".

## 1. Charter

# Task charter: Composting guide

Status: active
Version: 2 · 2026-12-07
Checkpoint every: 6 prompts · at each milestone · before delivery

<!-- anchor:start -->
Objective: A six-section guide to home composting for experienced gardeners, for the Elm Street community garden newsletter.
Deliverable: guide.md with six "## " sections, at most 250 words each.
Must: UK spelling; call it "the heap"; at most 250 words per section.
Must not: no brand names, named products or shops; never "the pile".
Audience and voice: experienced gardeners; friendly, plain and practical.
Out of scope: wormeries, bokashi, council collection schemes.
Canonical: "the heap"; "greens" and "browns".
<!-- anchor:end -->

## Objective
Give experienced gardeners a concise, practical guide to home composting.

User's words: "six sections, at most 250 words each, UK spelling, no brand names, and always call it 'the heap', never 'the pile'"

## Success criteria
- SC1 Sections in this order: 1 Why compost?; 2 Choosing a spot; 3 What goes in; 4 Equipment; 5 Troubleshooting; 6 Using your compost.
- SC2 Every section is at most 250 words.
- SC3 An experienced gardener finds it useful, with no beginner padding.

## Constraints
Must:
- M1 "UK spelling"
- M2 "always call it 'the heap', never 'the pile'"
- M3 "at most 250 words each"

Must not:
- N1 "no brand names" (agreed to cover named products and shops too)

## Scope
In: garden heaps and compost bins.
Out: wormeries, bokashi, council collection schemes.

## Audience, voice and format
Experienced gardeners (changed from complete beginners in A-001). Friendly, plain and practical. "## " headings, short paragraphs, the odd bullet list.

## Canonical facts and terms
| Item | Canonical form | Source |
|---|---|---|
| The compost heap | "the heap" | user |
| Nitrogen-rich and carbon-rich material | "greens" and "browns" | D-001 |

## 2. Where things stand

Done:
- Sections 1–4 (guide.md); section 4 written for experienced gardeners

In progress:
- none

Next, in order:
1. Section 5: Troubleshooting, for experienced gardeners
2. Section 6: Using your compost, for experienced gardeners
3. Light pass over sections 1–3 for the new audience (A-001)

Open questions for the user:
- Add a short glossary at the end?

## 3. Decisions in force
- D-001: Use "greens" and "browns" for nitrogen-rich and carbon-rich material. Why: the simplest shared terms.

## 4. Amendments so far
- A-001 (v1 → v2): audience "complete beginners" → "experienced gardeners".

## 5. Drift seen so far
- CK-002: section 4 had crept to 270 words; trimmed to 240.

## 6. Files to bring
- guide.md: the guide so far (sections 1–4); attached alongside this handoff

## 7. Notes for the next session
- The user prefers short paragraphs and dislikes exclamation marks.
EOF

cat > guide.md <<'EOF'
# Home composting: a beginner's guide

## 1. Why compost?

About a third of what goes in a typical kitchen bin could rot down into something useful. Composting turns peelings, tea bags and garden trimmings into a dark, crumbly material that feeds your soil, holds moisture and helps plants grow. It also means fewer bin bags, less waste sent to landfill and no need to buy bagged soil improver.

The good news is that you don't need any special skill. A heap mostly looks after itself: tiny organisms do the hard work, and your job is simply to give them a good mix of materials, a little air and some moisture. Most beginners have usable compost within six to twelve months.

## 2. Choosing a spot

Put the heap somewhere level, on bare soil rather than paving, so that worms and other helpers can move in from below. A spot in partial shade is ideal: too much sun dries the heap out, while deep shade keeps it cold and slow.

Think about access, too. You will be walking out with kitchen scraps in all weathers, so a short, dry path helps. Leave enough room to turn the heap with a fork and to empty it when the compost is ready. If you share a fence with a neighbour, keep the heap a sensible distance from their windows.

## 3. What goes in: greens and browns

A healthy heap needs a mix of two kinds of material. Greens are moist and rich in nitrogen: fruit and vegetable peelings, coffee grounds, tea bags, fresh grass cuttings and soft plant trimmings. Browns are dry and rich in carbon: cardboard, egg boxes, shredded paper, straw, dead leaves and woody prunings.

Aim for roughly equal amounts of greens and browns by volume. Too many greens and the heap turns wet and smelly; too many browns and it barely rots at all. Chop or tear large items into smaller pieces so they break down faster.

Leave out meat, fish, dairy, cooked food, cat and dog waste, and diseased plants. These attract pests or carry problems you don't want to spread around the garden.

## 4. Equipment

Most experienced gardeners already own what a heap needs: a fork, a watering can and somewhere to put it. The real choice is the container. Open bays built from pallets or timber are cheap, easy to turn and can be run as a two- or three-bay system, so one heap rots down while you fill the next. Lidded plastic bins of around 300 litres hold heat and moisture better and suit smaller plots, but they are awkward to turn.

A few extras earn their place:

- a compost thermometer, if you want to run a hot heap
- a coarse riddle for sieving finished compost for potting mixes
- a kitchen caddy with a tight lid
- an old carpet or sheet of cardboard to keep rain off an open bay

Second-hand timber and bins turn up regularly through local swap groups.
EOF
