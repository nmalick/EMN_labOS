# Working rules

Imported by the root `CLAUDE.md`, so these apply in the umbrella and in every project repo beside
it. Writing style: `VOICE.md`.

## 1. Check accounts before anything else
At the start of every session, before any work:
- `git config user.email` for this repo → `nmalicksn@gmail.com`.
- `gh api user --jq .login` → `nmalick`. Switch with `gh auth switch -u nmalick` if it isn't.
- Each connected MCP connector: one cheap identity read where it offers one. The account must be
  personal, never one matching the work identifiers in `hooks/identities.local`.

Report the result in one line. **Stop on any mismatch**, say what needs switching, and never
switch an account silently or work around it.

## 2. Ask before anything bigger than a simple edit
A simple edit is one small, unambiguous change to an existing file. Anything else — several files,
a new file, a rename or delete, a change to a schema, gate or config, or a request that could be
read two ways — starts with clarifying questions, before planning or building.
Ask them one at a time with the question tool (a decision card, or `AskUserQuestion` where the
session has no card), each with Claude's recommended option, and wait for the answer before the next
question. Never post a list of questions in chat.

## 3. Confirm before git, new files, or publishing
Never do any of these without an explicit request or a clear yes:
- commit, branch, push, or open/close/merge a PR
- create a new file
- publish anything: an Artifact page, a deploy, an external post

Editing existing files inside an approved task is fine. Invoking a command whose job is to commit
(`/improve`, `/labos-maintenance`) is itself the request. Approval covers that one action and does
not carry to the next.

## 4. Update the architecture doc in the same PR
In a repo with an architecture reference (`project-os/engineering/architecture.md`), a PR that
changes code also updates the sections that describe that code, in the same PR. The repo's
`project-os/ops/ref-map.md` says which sections each path touches; advance the doc's
`verified_against` and its last-checked cursor too. `/update-ref <slug>` after a merge is the
backstop for anything missed, not the plan.

## 5. Close a session before it is archived
When the owner says a session is ending, or before a cloud session is archived:
1. Pull the main branch and merge it into the working branch.
2. List, in one table, everything that lives only in the session: uncommitted or unpushed work,
   scratch files, unmerged branches, live artifacts that differ from the repo, and steps skipped or
   not checked. A cloud session's files are gone once it is archived.
3. With a yes (rule 3), commit and push what is worth keeping: code, docs, decision-log rounds, and
   the source of every artifact published in the session, next to its doc in `project-os/`.
4. Update the trackers: board cards, logs and decisions, and the test tracker for anything shipped.
   Read the live artifact first, keep what other sessions added, republish, and commit the repo
   copy so the two match.
5. List the review artifacts that can be deleted; delete one only on the owner's yes.
6. Open or merge a PR only as rule 3 allows.

## 6. Use the tools you have before asking the owner
Before asking the owner to do a step (deploy, set a value, change a setting, look something up),
check the connector docs, `project-os/connectors/` in `bil-app`, `safar` and `Qari`: one file per
connector, CLI and injected key, with its account, access type, tools and limits.
- If a tool does the step, do it yourself. Writes still need a yes (rule 3).
- If none can, name the tool you checked and why it can't (a 403, a missing scope, not connected),
  then ask.
- When a tool's access turns out different from its file, update that file in all three repos.

## 7. Review artifacts go one item at a time
Any artifact built for the owner to review (a change, a design, copy, a set of proposals) presents
the items one by one, with next and back. Each item has **Approve / Change / Deny** and a notes box,
and the page shows how many are answered. An item with several options (A, B, C) shows them
with a picker, then Approve / Change / Deny. Answers save with the artifact so the next session reads
them. Owner rule, 2026-12-07.
