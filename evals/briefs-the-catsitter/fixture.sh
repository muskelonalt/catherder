#!/usr/bin/env bash
# Later in the task: charter v2 (audience changed to experienced gardeners in A-001),
# sections 1-4 written, an open question about a glossary, section 5 next.
set -euo pipefail
mkdir -p catherder

cat > catherder/charter.md <<'EOF'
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

## Deliverables
| # | Deliverable | Format and length | Done when |
|---|---|---|---|
| 1 | guide.md | Six "## " sections, at most 250 words each | All six written and checked |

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

## Assumptions (not confirmed by the user)
- AS1 Readers have a garden, not just a balcony. If wrong: add a small-space note to section 2.

## Milestones
1. Sections 1–3
2. Sections 4–6
3. Final check and delivery
EOF

cat > catherder/ledger.md <<'EOF'
# Ledger: Composting guide
Append only, newest at the bottom. D = decision, A = amendment, CK = checkpoint.

## D-001 · Decision · 2026-12-07 10:05
Decision: Use "greens" and "browns" for nitrogen-rich and carbon-rich material.
Why: The simplest shared terms; "nitrogen materials" was rejected as too technical.
By: user
Affects: sections 3 and 5

## CK-001 · Checkpoint · 2026-12-07 10:40 · after milestone 1
Verdict: ON COURSE
Findings:
- M1, M2, M3, N1: held across sections 1–3 (guide.md).
Corrections: none
Next check: after section 4, or in 6 prompts

## A-001 · Amendment · v1 → v2 · 2026-12-07 15:10
Change: audience "complete beginners" → "experienced gardeners"
Why: The newsletter editor asked for a guide aimed at the allotment society's regulars.
Asked by: user
Invalidates: sections 1–3 need a light pass for the new audience

## CK-002 · Checkpoint · 2026-12-07 16:55 · after section 4
Verdict: MINOR DRIFT
Findings:
- M3: slipping. Section 4 had reached 270 words (guide.md § 4).
Corrections: trimmed section 4 to 240 words.
Next check: after section 5, or in 6 prompts
EOF

cat > catherder/state.md <<'EOF'
# State: Composting guide
As of 2026-12-07 16:55 · charter v2 · last check CK-002: MINOR DRIFT (fixed)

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

Files:
- guide.md: the guide so far; this folder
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
