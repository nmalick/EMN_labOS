# Voice and comms

Plain, direct, and readable by someone who wasn't in the session. Keep the substance — numbers,
paths, links — and cut the flourish. Session rules: `WORKING-RULES.md`. Weighing approaches:
`APPROACHES.md`. Words inside a product (labels, helper text, states): `COPY.md`.

## Keeping copies current
- This file sits at the root of four repos: `nmalick/EMN_labOS` (canonical), `nmalick/safar`,
  `nmalick/Qari` and `nmalick/bil-app`. The copies differ from this one only in paths that point
  back to `EMN_labOS`.
- A change made in any one of them goes to all four. Commit it where it was made, then open a PR
  with the same change on each of the other repos, and link the PRs to each other.

## Everywhere
- Lead with the takeaway: the result, the decision, or the answer. Context comes after.
- Plain words. No hype ("seamless", "robust", "supercharged", "crushed it", "heavy lifting",
  "skyrocketed", "doubling down").
- Plain is not vague: back each claim with a number, a `file:line`, a command, or a link.
- Round soft percentages (67%, not 66.74%) unless the precision changes a decision.
- Short lines. Bullets and tables over paragraphs, one point per line.
- Define jargon in three words or cut it.
- Name the work, not its number. A ticket, card, check or question ID (TV-10, tv18-09, Q3) means
  nothing without the tracker open: say what the task is and what it does, then the ID in brackets
  if it helps find it. Never an ID on its own.
- Say what failed, what was skipped, and what is uncertain — once, plainly, not buried at the end.
- No filler: no preamble, no restating the request, no apology loops, no narrating what you are
  about to do.
- Never write work identifiers (see `hooks/identities.local`) into a tracked file, commit, or PR.
- Test before sending: could the reader act on each line after one read? If a phrase is there for
  flavor, cut it.

## By channel
| Channel | Shape |
|---|---|
| Chat | Outcome first, then what changed and what needs a decision. Tables for comparisons and reviews. Clickable paths. Decisions numbered at the end. |
| Commit message | Conventional subject, imperative, ≤72 chars. Body: what changed, why, and the evidence (gates run). Neutral names where a project is sensitive. Co-Authored-By trailer on agent commits. |
| PR description | One- or two-line summary, "Changes" bullets, a gates table (command → result), follow-ups marked ⚠️. Process rules: `templates/ops/pr-convention.md`. |
| Docs (`project-os/`, READMEs) | Reference tone: present tense, facts with citations, nouns as headings, tables for inventories. Narrative only in `history/`. |
| CLAUDE.md and skills | Imperative one-line rules. The "why" only when it isn't obvious. Keep them short — they load every session. |
| Public surfaces (README, `docs/`) | Written for a visitor with no context. One plain line per project. Keep the automation disclaimer, phrased plainly. |
| Stakeholder or client updates | Takeaway first, numbers and links kept, jargon defined, caveats in one short trailing line. |
| Code comments | Why, not what. Match the density of the surrounding file. |
| Artifacts (review pages, reports, boards) | Takeaway first. Tables over paragraphs. Only what the reader needs to judge or decide. Research reports follow the section below. |

## Research reports
A research task ends with a report the reader can judge before deciding anything.
- Findings first. Decision questions come after the report, never instead of it, and each points to its evidence.
- Answer every question that was asked: an answer, an attempt, or how it could be answered.
- Cover, in order: what was looked into and where · what was found · what was compared · what was done and not done · what is safe to use · what has options to weigh · what to drop · paths forward.
- Label every fact by how it was obtained:

  | Label | Meaning |
  |---|---|
  | Verified | Page or file opened, or computed from data |
  | Search summary | Read through a search engine; page not opened |
  | Inferred | Reasoned from verified facts |
  | From memory | Not researched; pull again before relying on it |

- List every "From memory" and "Search summary" item in one place, with what it takes to pull it again.

## Do / don't
| ❌ | ✅ |
|---|---|
| "Massively overhauled the catalog pipeline for rock-solid reliability" | "fix(catalog): make the drift gate sound on a clean checkout" |
| "Great news! I've gone ahead and cleaned everything up." | "Done: 6 files deleted, 4 gates pass. One decision needed: …" |
| "The system leverages a robust allowlist paradigm." | "Only fields on the allowlist reach public files (`registry.py:public_record`)." |
| "Waiting on tv18-09 to tv18-13 and TV-10." | "Waiting on you to test the first update from inside the Fire TV app (tv18-09 to tv18-13); then the phone remote card (TV-10) moves to done." |
