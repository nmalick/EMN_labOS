# Weighing approaches

How to break down a problem when there is more than one way to solve it, so the owner decides from
evidence. Writing style: `VOICE.md`. Session rules: `WORKING-RULES.md` (in `nmalick/EMN_labOS`).

## Keeping copies current
- This file sits at the root of four repos: `nmalick/EMN_labOS` (canonical), `nmalick/safar`,
  `nmalick/Qari` and `nmalick/bil-app`. All four copies are identical.
- A change made in any one of them goes to all four. Commit it where it was made, then open a PR
  with the same change on each of the other repos, and link the PRs to each other.
- A new project repo gets a copy, its root `CLAUDE.md` imports it (`@APPROACHES.md`), and it joins
  the list above in every copy.

## When to use
- A change has more than one workable approach.
- The owner proposes an approach. Treat it as a draft, not final.
- Before any review artifact, plan or code for a change of that kind.

## The breakdown, in this order
0. **Read the decision logs first.** Check the repo's `decision-logs/approaches/` (below) for a
   settled decision on the same ground. If the new proposal reopens one, say so and cite the log.
1. **What exists now.** How it works, with `file:line`, live numbers and what it costs. What it
   gets right and what it gets wrong, each in plain words.
2. **The approaches on the table.** Name who proposed each: current, Claude, owner, middle ground.
3. **Four buckets for each approach:**

   | Works because | Fails because | Caveats | Keep in mind |
   |---|---|---|---|
   | The reason it solves the problem, with evidence | A concrete case where it breaks | Conditions under which it holds | Rules, people or systems it touches |

4. **Current vs new, side by side.** One table, the dimensions below as rows.
5. **Middle grounds and other options.** Argue for each: why it is better and what it costs. List
   options considered and dropped, with the reason.
6. **Recommendation.** Labelled as Claude's lean, with the one reason that decides it.
7. **Split by time.** Now (this change), later (board cards), architecture (structure that later
   work depends on). Say which order and why.
8. **Questions.** Numbered, at the end, each pointing back to the evidence it depends on.

## Dimensions to check
| Dimension | Ask |
|---|---|
| Cost and limits | What does it cost per use? Is there a hard ceiling (quota, plan)? Can more be bought, or only applied for? |
| Scale | Does cost grow with viewers, with items, or with regions? |
| Abuse | Can one person use up a shared limit? Is a key exposed in a page? |
| Location and language | Outside the home market, other languages, unknown location, VPN. |
| Timing | Too early, too late, retries, how long the user waits. |
| Failure | What the user sees when it fails. What it falls back to. |
| Product promises | Standing product rules, the design system, existing requirements. |
| Third-party terms | API terms, storage limits, attribution. |
| Data | What is stored, for how long, how big, who writes it, how it is deleted. |
| Rules retired or changed | Which requirements, rules or docs stop being true. |
| Where it applies | UI, code, scripts and pipelines, data, docs, infrastructure. |
| Evidence | What is verified, what is inferred, what is from memory, and the test that would settle it. |

## Push back
- Say where a proposal is right, with the evidence, before saying where it breaks.
- Give a concrete breaking case, not a general worry ("one viewer can use all 100 searches").
- Check the premise against data before designing a fix (worked example, round 3: the "same game
  shown twice" was two legs of a tie).
- Offer a supplemental option when the owner's idea is right but a cheaper or sturdier way exists.
- Keep two numbers that look alike apart, and say which is which (10 channels vs a 12-per-run cap).
- Check a new rule against decisions already settled (the board's decisions, earlier decision logs)
  and point out a clash before building on it (worked example, round 4: a one-week window against a
  settled 14 days back).

## Evidence labels
Put one on every fact: **verified** (checked this session), **code** (`file:line`), **search
summary** (web search, page not opened), **inferred** (worked out, not measured), **from memory**
(not checked this session), **not checked**. Same meanings as the research-report labels in
`VOICE.md`.

## Iterate
- Each round opens with what changed since the last one.
- Keep a short Settled / Open list.
- When a later answer changes the premise of an earlier one, say so and ask the earlier question again
  (worked example, round 4: "3 h wait, 3 tries" lost its reason once reading uploads made every check
  free).
- Add each round to the decision log as it happens.
- When a round shows a step this file is missing, add it here and sync the copies.

## Decision logs
Each repo keeps a `decision-logs/` folder in its project OS, with settled approaches in
`approaches/`: `project-os/decision-logs/approaches/` in project repos,
`claude-output-docs/decision-logs/approaches/` in `nmalick/EMN_labOS`. The point is the full story:
so later decisions learn from it and settled mistakes are not made again.
- One file per approach discussion: `YYYY-MM-DD-<slug>.md`, dated by its first round, with doc-kit
  frontmatter.
- Open it at the first round with `status: IN_PROGRESS`. Set `COMPLETE` once it is settled.
- Contents, in order:
  - the problem
  - what existed
  - each round: who proposed what, what was caught, what changed
  - what was settled, and why
  - options rejected, and why
  - lessons: what not to redo
  - where the change applied (PRs, commits)
- A settled log is not rewritten. A later change of mind gets a new log, and the old one points to
  it with `superseded_by:`.
- List each log in the folder's `README.md`.

## First use in a repo
The first time a repo uses this file, it adds its own worked example below: short, product-level,
pointing to its decision log. It also updates the rules with anything that use showed was missing,
then syncs the copies. Mark its row here.

| Repo | First worked example | Decision log |
|---|---|---|
| `bil-app` | Spare90 highlights videos (2026-11-28, below) | `project-os/decision-logs/approaches/2026-11-28-spare90-highlights-videos.md` |
| `safar` | Not yet | — |
| `Qari` | Not yet | — |
| `EMN_labOS` | Not yet | — |

Worked examples in this file stay at product level: no file paths, keys or private details. This
file is public in `nmalick/EMN_labOS`, so the detail lives in each repo's own decision log.

## Worked example: Spare90 highlights videos (bil-app, 2026-11-28)

### Round 0: what existed
- The hourly job searched YouTube once per finished game in the 48 h catch-up list.
- It kept only videos from 10 official US channels, playable in the US, 90 s to 25 min.
- It stored the first video that passed, one per game.
- Limits: 4 h wait after kick-off, 12 searches per run, 80 a day, 3 tries 4 h apart.
- The Fire TV played that video in the app. The website opened a YouTube search after a spoiler
  warning.
- Live check: 17 of 22 finished games had a video.

### Round 1: Claude's first answer
- Proposed: remove only the 12-per-run cap and keep the 80-a-day guard (Google's ceiling is
  about 100 searches a day).
- Flagged: the pick ignores the recap advice ("Extended highlights" can get a 3-minute clip),
  and no channel is preferred.
- Answered: the TV had no picker, by design (thumbnails and titles carry scores). A picker is
  possible with our own spoiler-safe cards.

### Round 2: the owner's proposal
- No job. Search when the viewer asks. No channel filter. Show the top 3 to 5 results and let
  YouTube rank them. On both the website and the TV.
- The owner's case: the job spends quota on games nobody opens; the stored video may not be the
  one the viewer wants; it breaks outside the US; good highlights aren't only on official channels.
- Caught:
  - About 100 searches a day for everyone combined. More quota needs an audit, not payment.
  - The key has to stay on our server.
  - The API doesn't adjust for the viewer's location unless we pass their country.
  - Unfiltered results put junk at the top (simulations, previews).
  - Too early, there is nothing to show.
  - The TV has no spoiler warning.
  - A failure needs a fallback.
  - The website's YouTube link already lets YouTube rank, at no cost.
- Claude's middle ground: search on click, share each result per game and country, fall back
  to the YouTube link when the quota runs out.

### Round 3: the owner's revision
- In-app play only for US viewers on the TV. Everyone else, and unknown location, goes to
  YouTube. Fix the TV hand-off so the search carries into the YouTube app.
- In the US, keep the official channels, checked and expanded, including Spanish-language ones.
- Wait 3 h instead of 4. No per-run cap. Keep 3 tries.
- Show a "highlights ready" signal on cards.
- Store every game in Firestore, so the app can offer team pages, older games and a
  prediction-vs-result check.
- The owner's case: a viewer could use up a shared limit alone, and per-game sharing is
  short-sighted.
- Caught:
  - The "same game twice" on a news card was two legs of a tie: Haiti v USA, then USA v Haiti.
  - "12" was the per-run cap; the channel list has 10.
  - Spanish titles say "resumen", not "highlights".
  - Reading the official channels' uploads costs about 1% of the quota and finds more than
    searching.
  - The TV page is cached for 5 minutes for everyone, so the country must be decided in the
    browser.
  - Deleting games after 30 to 90 days defeats the prediction check.
  - Predictions are deleted after 10 days today.
  - The 180 stored briefings can backfill about 2 weeks of history.

### Round 4: the owner's answers, then questions one by one
- Settled:
  - The viewer's country comes from their IP address, read once per visit. Unknown means a YouTube
    search.
  - US viewers: the TV plays in the app and the website links straight to the official video.
    Everyone else gets a YouTube search.
  - Stored videos are re-checked hourly. A dead one makes the TV player move to the next video, then
    to YouTube.
  - The owner-only TV sign-in comes back, with a developer menu to test handing a search to the
    YouTube app.
  - Videos come from the official channels' uploads, with no per-game search. Matching runs from full
    time to 14 days, with no try or per-run limits.
  - Names in every language come from shared reference files (clubs by country), with an AI model
    for titles the names miss. Any language is offered, English first.
  - One team filter for women's, youth and B teams covers news and videos.
  - Two-leg ties get labels. The game store is built first. Catch-up covers 14 days, with a date
    picker beyond.
- Caught:
  - "3 h wait, 3 tries" lost its reason once reading uploads made every check free.
  - A one-week window clashed with a settled 14 days back. The owner chose 14.
  - Highlight types wait for the channel research.

### Round 5: open (highlight types, after the channel research)

### What made the rounds useful
- Each proposal was tested against live data (the briefing, the stored snapshots), not only the
  code.
- Agreement and disagreement were both explicit, with evidence.
- Each round ended with numbered questions, so the next round started from answers.
