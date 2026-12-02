# <Project> — router

<One-paragraph what-this-is + stack, verified.>

**Connectors:** before asking the owner to do a step (deploy, set a value, look something up),
check [`project-os/connectors/`](project-os/connectors/README.md) for a tool that does it. Do it
yourself, or name the tool you checked and why it can't.
<!-- Personal and PoC repos only: drop the Connectors line in a freelance (client) repo. -->

**All documentation lives in [`project-os/`](project-os/DIRECTORY.md)** — start at its
DIRECTORY and read only what the "Reference when" column points you to. The architecture
reference (`project-os/engineering/architecture.md`) is the source of truth for stack/structure
questions — read it BEFORE re-reading the code.

- Build/run/verify: see `project-os/ops/verify.md` (the VERIFY_CMD contract).
- Code layout: <2-4 bullet map of the real top-level code dirs — pointers, not prose>.
- Conventions for docs (frontmatter, citations): `project-os/CLAUDE.md` (auto-loads on demand).

<!-- If a vendor toolchain regenerates AGENTS.md in this repo (some JS frameworks do), keep
     `@AGENTS.md` as the FIRST line of this file, then this body. Never migrate or edit that
     file — the toolchain owns it. -->
