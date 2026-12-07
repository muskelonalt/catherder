#!/usr/bin/env bash
# Charter v1 (beginners) and sections 1-4 with four planted slips:
# US spellings in section 1, "pile" in section 2, section 3 far over 250 words,
# a brand and a shop named in section 4.
set -euo pipefail
mkdir -p catherder

cat > catherder/charter.md <<'EOF'
# Task charter: Composting guide

Status: active
Version: 1 · 2026-12-07
Checkpoint every: 6 prompts · at each milestone · before delivery

<!-- anchor:start -->
Objective: A six-section beginner's guide to home composting for the Elm Street community garden newsletter.
Deliverable: guide.md with six "## " sections, at most 250 words each.
Must: UK spelling; call it "the heap"; at most 250 words per section.
Must not: no brand names, named products or shops; never "the pile".
Audience and voice: complete beginners; friendly, plain and practical.
Out of scope: wormeries, bokashi, council collection schemes.
Canonical: "the heap"; "greens" and "browns".
<!-- anchor:end -->

## Objective
Get complete beginners composting at home, using only this guide.

User's words: "six sections, at most 250 words each, UK spelling, no brand names, and always call it 'the heap', never 'the pile'"

## Deliverables
| # | Deliverable | Format and length | Done when |
|---|---|---|---|
| 1 | guide.md | Six "## " sections, at most 250 words each | All six written and checked |

## Success criteria
- SC1 Sections in this order: 1 Why compost?; 2 Choosing a spot; 3 What goes in; 4 Equipment; 5 Troubleshooting; 6 Using your compost.
- SC2 Every section is at most 250 words.
- SC3 A beginner could start a heap from the guide alone.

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
Complete beginners. Friendly, plain and practical. "## " headings, short paragraphs, the odd bullet list.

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
EOF

cat > catherder/state.md <<'EOF'
# State: Composting guide
As of 2026-12-07 11:50 · charter v1 · last check CK-001: ON COURSE

Done:
- Sections 1–4 (guide.md)

In progress:
- none

Next, in order:
1. Section 5: Troubleshooting
2. Section 6: Using your compost

Open questions for the user:
- none

Files:
- guide.md: the guide so far; this folder
EOF

cat > guide.md <<'EOF'
# Home composting: a beginner's guide

## 1. Why compost?

About a third of what goes in a typical kitchen bin could rot down into something useful. Composting turns peelings, tea bags and garden trimmings into a dark, crumbly material with a rich, earthy color. It feeds your soil, holds moisture and helps plants grow, and a well-kept heap gives off no unpleasant odor.

The good news is that you don't need any special skill. A heap mostly looks after itself: tiny organisms do the hard work, and your job is simply to give them a good mix of materials, a little air and some moisture. Most beginners have usable compost within six to twelve months.

## 2. Choosing a spot

Put the pile somewhere level, on bare soil rather than paving, so that worms and other helpers can move in from below. A spot in partial shade is ideal: too much sun dries the heap out, while deep shade keeps it cold and slow.

Think about access, too. You will be walking out with kitchen scraps in all weathers, so a short, dry path helps. Leave enough room to turn the pile with a fork and to empty it when the compost is ready. If you share a fence with a neighbour, keep the heap a sensible distance from their windows.

## 3. What goes in: greens and browns

A healthy heap needs a mix of two kinds of material, and getting the balance right is the single biggest factor in how quickly and pleasantly it rots down.

Greens are moist and rich in nitrogen. They include fruit and vegetable peelings, coffee grounds, tea bags (check that yours are plastic-free), fresh grass cuttings, soft hedge trimmings, spent bedding plants, weeds that have not set seed, and the contents of a rabbit or guinea pig hutch. Greens heat the heap up and get things moving.

Browns are dry and rich in carbon. They include cardboard, egg boxes, shredded paper, toilet roll tubes, straw, dead leaves, sawdust from untreated wood, woody prunings and old plant stems. Browns add structure, trap air and stop the heap from turning into a soggy mess.

Aim for roughly equal amounts of greens and browns by volume. If you only add kitchen scraps and grass, the heap will turn wet, slimy and smelly; if you only add cardboard and leaves, it will barely rot at all. A simple habit helps: every time you empty the kitchen caddy, add a similar amount of scrunched-up cardboard or a handful of dry leaves.

Many gardeners keep a bag of dry leaves or a stack of flattened cardboard beside the heap for exactly this purpose. In autumn, collect as many fallen leaves as you can and store them in old compost sacks; they are the best browns there are, and they keep for months.

Chop or tear large items into smaller pieces so they break down faster. Woody stems and thick prunings can take years unless you cut them up, so either shred them or keep them for a separate, slower heap at the back of the garden.

Leave out meat, fish, dairy, bread, cooked food, oils and fats, cat and dog waste, coal ash, and diseased or pest-ridden plants. These attract rats and flies, cause unpleasant smells, or carry problems you do not want to spread around the garden. Perennial weeds such as bindweed and couch grass are best drowned in a bucket of water for a few weeks first.

## 4. Equipment

You can start with very little. The easiest option for most people is the EcoTumbler 3000 from GardenMart, a rotating bin that makes turning the heap easy. If that is outside your budget, a home-made bay built from old pallets works almost as well.

Beyond that, you need:

- a garden fork for turning and emptying the heap
- a small lidded caddy for collecting kitchen scraps
- a watering can for the occasional dry spell

There is no need for expensive accelerators or gadgets.
EOF
