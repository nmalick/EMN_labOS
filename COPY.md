# Copy standard

How to write the words people read inside a product: labels, helper text, empty, hidden, error and
success states, dialogs, prompts. Chat, docs, commits and PRs follow `VOICE.md`. Weighing approaches:
`APPROACHES.md`. Session rules: `WORKING-RULES.md` (in `nmalick/EMN_labOS`).

## Keeping copies current
- This file sits at the root of four repos: `nmalick/EMN_labOS` (canonical), `nmalick/safar`,
  `nmalick/Qari` and `nmalick/bil-app`. All four copies are identical.
- A change made in any one of them goes to all four. Commit it where it was made, then open a PR
  with the same change on each of the other repos, and link the PRs to each other.
- A new project repo gets a copy, its root `CLAUDE.md` imports it (`@COPY.md`), and it joins the
  list above in every copy.

## When to use
- Before writing or changing any word a user reads: a screen, page, dialog, notification, email,
  store listing, or the product UI shown in a review artifact.
- Every design and every review of a design checks its copy against this file and cites the rule
  numbers (C1 to C17) on each line it changes.
- AI-written text shown as UI (a label, a status, a summary line) follows it too.

## The default: say less
1. **C1 Data first.** By default a line holds only counts, ranges, times and status: "25 games",
   "Today and tomorrow", "Updated 6:13 PM". These almost always stay.
2. **C2 A sentence only when needed.** Add a sentence only when the screen can't be used without it.
   Then one sentence, about 8 words. Errors follow the same rule.
3. **C3 One point per line.** Two ideas make two lines, or one of them goes.
4. **C4 No repeats.** Don't say what the title, the button, the label or the options next to the line
   already say. ("Which settings do you keep?" above three options needs no "Keep one, or merge both.")
5. **C5 No mechanics on screens.** Don't explain how the product works next to the content: weights,
   boosts, update schedules, storage, sources, timers. An info explainer, help or About page can say
   more, at the level C17 allows.

## States
6. **C6 Warnings at the moment of risk.** Warn just before the risky action or on the item that hides
   the risk. No reminders elsewhere: a setting the user turned on doesn't need restating on every
   screen.
7. **C7 Hidden, locked and disabled items.** Two words: "Score hidden", "Result hidden". When the
   reason matters, one plain sentence: "Titles hidden because they may show the score". The control
   that changes it sits beside the line, so the line doesn't explain how.
8. **C8 Empty sections hide.** Don't show "Nothing here yet" for a section; remove it. When a whole
   screen is empty, say what is missing and, if there is one, the next date or step: "Nothing in your
   leagues on this day. Next games are on Saturday."
9. **C9 Errors.** What failed, then the one next step, only when the user can act: "Too many wrong
   attempts. Try again in a few minutes." No codes, no blame, no "please". Two short sentences at
   most.
10. **C10 Success.** Confirm and stop: "Signed in as name@example.com." No recap of what the feature
    does now.

## Words and form
11. **C11 One wording per idea, everywhere.** A pitch, a prompt or a state reads the same on every
    surface (web, TV, phone). Keep the agreed wordings in the project's design system.
12. **C12 No hedging.** Don't write "Optional" or "(optional)"; make the step skippable instead. Mark
    what is required, not what isn't.
13. **C13 Plain and short.** The user's words, not the system's ("Sign in", not "Authenticate").
    Sentence case. Numerals ("8 characters"). A sentence never joins two thoughts with "·" or ":";
    the dot only separates counts and status ("155 results · last 14 days").
14. **C14 Instructions once, in their place.** Keys and gestures live in the place built for them (a
    key hints bar, a first-run tip), not inside the content. Keep a gesture hint where the gesture is
    hard to discover.

## Saying what the product does
15. **C15 Direct verbs.** Say what happens with a plain verb a non-technical user would use: "saved",
    "stored", "deleted", "released", "available". No imagery or team jargon: not "stays on this
    device", "follows you to every device", "sits in your apps", "comes to iPhone", "shipped".
16. **C16 No tools or vendors.** Users don't need the stack. Don't name the database, analytics,
    hosting, AI model or data provider. Say what is done: "We save your account details", "We count
    page views anonymously".
17. **C17 The method at category level.** When explaining how something is calculated, name the
    kinds of input and that they are combined, enough to show the work is careful: "built from what's
    at stake, the teams, the matchup and the players". Never weights, percentages, internal
    thresholds, formulas, data sources by name or pipeline steps; that is the product, and a
    competitor could rebuild it from them. Outputs users act on (a 0 to 100 score, its tier ranges)
    can show.

## Exceptions
- **Privacy, deletion, money and legal text** says completely what is saved, who sees it and how to
  delete it, then is as short as those facts allow. Tools and vendors still stay out (C16).
- **Content is not copy.** Articles, summaries and descriptions follow their own brief, but the labels
  and states around them follow this file.

## Test before shipping
For each line, in order:
1. Is it a count, range, time or status? Keep it.
2. Would the screen work without it? Cut it.
3. Does something next to it already say it? Cut it.
4. Is it more than one point, or over about 8 words? Shorten it.
5. Does it explain how the product works? Move it to an explainer, at category level (C17).
6. Does it name a tool, vendor or number from inside the method? Remove it (C16, C17).
7. Is the verb an image ("stays", "follows you", "comes to")? Use the plain verb (C15).
8. Does the same idea read differently elsewhere? Use the agreed wording.

## Reviewing copy
- List every line with where it shows, when it shows and its `file:line`.
- Cover every state, not only the main screen: empty, no results, loading, error, hidden, success and
  first run. A state that can't be captured gets a drawn mock. Unreviewed copy ships in these states.
- Give each a verdict (pass, shorten, cut, the owner's call) with the rule number and the proposed
  wording.
- Set the standard before the lines: ask the questions that settle whole groups, so the owner reviews
  exceptions, not every line.
- Record the agreed wordings and any new rule in the project's design system, and bring a new rule
  back to this file (and its copies).

## First use in a repo
The first time a repo uses this file, it adds its own worked example below: short, product-level,
pointing to its decision log. Mark its row here.

| Repo | First worked example | Decision log |
|---|---|---|
| `bil-app` | Spare90 helper text (2026-12-07, below) | `project-os/decision-logs/approaches/2026-12-06-spare90-helper-text-standard.md` |
| `safar` | Not yet | — |
| `Qari` | Not yet | — |
| `EMN_labOS` | Not yet | — |

Worked examples in this file stay at product level: no file paths, keys or private details. This file
is public in `nmalick/EMN_labOS`, so the detail lives in each repo's own decision log.

## Worked example: Spare90 helper text (bil-app, 2026-12-07)
- **Problem:** helper text had grown without design review. Lines restated spoiler protection,
  explained how scores and updates work, and repeated titles.
- **Round 1:** 51 lines, each with keep, change or remove. Too many single decisions; no answers came
  back.
- **Round 2:** a draft standard and 9 questions first, then 92 lines with a verdict each: 44 pass, 31
  shorten, 15 cut, 2 for the owner.
- **Owner's answers that became rules:**
  - Stricter than proposed: counts, ranges and status by default; a sentence only when needed (C1,
    C2).
  - Hidden items in two words, or one plain sentence, never "Hidden: …" (C7, C13).
  - No "Optional" in any sign-in pitch or field (C12).
  - Confirm and stop after success (C10).
  - Empty sections hide (C8).
  - The swipe hint stays (C14).
- **Round 3:** reading the privacy text, the owner added three rules: plain verbs instead of images
  (C15), no tools or vendors (C16), and explain the method only at category level, so a competitor
  can't rebuild it (C17).
- **Lessons:** ask the standard questions before showing every line; the answers settled about 60 of
  the 92 lines at once. Review the explainers and About text too, not only the screens: that is where
  the method leaks.
