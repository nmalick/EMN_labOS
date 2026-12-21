#!/usr/bin/env bash
# EMN_labOS — bootstrap: stand up the full personal environment on a fresh machine.
#
#   gh auth login --web && gh repo clone nmalick/EMN_labOS ~/EMN_labOS && bash ~/EMN_labOS/scripts/bootstrap.sh
#
# Needs git and gh installed first: the umbrella is private, so nothing can be fetched signed out.
#
# Idempotent: clones are pulled/skipped if present; ~/.claude is backed up before any restore.
#
# Two private repos, by design. The umbrella holds the OS and the rules. The config repo
# (nmalick/labos-config) holds the machine-local data kept out of the umbrella: identities.local,
# the private half of the ~/.claude snapshot, and the project clone list. Before Phase B those
# files were copied between machines by hand, and a machine that missed identities.local had a
# fail-closed identity wall — every commit blocked — plus a clone list of exactly one repo.
#
# Flags / env:
#   --config-only        restore ~/.claude from the snapshot ONLY. Skips gh auth, the umbrella
#                        clone, the config repo, project clones, AND the git identity +
#                        core.hooksPath setup — i.e. it does NOT stand up the identity wall.
#                        It restores from whatever home-claude{,.local}/ is already on disk.
#   LABOS_UMBRELLA=<dir>     use an existing local umbrella instead of $HOME/EMN_labOS
#   LABOS_CONFIG_REPO=<o/r>  private config repo (default nmalick/labos-config)
#   LABOS_CONFIG_DIR=<dir>   where to clone it (default $HOME/.labos-config)
# Test the restore path against an isolated home without auth/network:
#   HOME=/tmp/labos-test LABOS_UMBRELLA="$PWD" bash scripts/bootstrap.sh --config-only
set -uo pipefail
# Windows Python defaults to the cp1252 code page; the helper scripts print and write UTF-8.
export PYTHONUTF8=1

MODE="full"
[ "${1:-}" = "--config-only" ] && MODE="config"

GH_USER="nmalick"
NAME="Malick Ndiaye"
EMAIL="nmalicksn@gmail.com"
UMBRELLA="${LABOS_UMBRELLA:-$HOME/EMN_labOS}"
HOOKS="$UMBRELLA/hooks"
CLAUDE_DIR="$HOME/.claude"
CONFIG_REPO="${LABOS_CONFIG_REPO:-nmalick/labos-config}"
CONFIG_DIR="${LABOS_CONFIG_DIR:-$HOME/.labos-config}"
CLONE_LIST="$CONFIG_DIR/clone-list.tsv"
# Claude derives a project slug from the absolute path: every non-alphanumeric character becomes -.
# Derive it from $UMBRELLA rather than hardcoding, or memory restores to the
# wrong path whenever $HOME or the umbrella location differs from this machine.
# On Windows Claude slugs the native path (C:\Users\… → C--Users-…), not Git Bash's /c/Users/….
MEM_PATH="$UMBRELLA"
command -v cygpath >/dev/null 2>&1 && MEM_PATH="$(cygpath -m "$UMBRELLA")"
MEM_REL="projects/$(printf '%s' "$MEM_PATH" | sed 's/[^A-Za-z0-9]/-/g')/memory"
ts="$(date +%Y%m%d-%H%M%S)"

say()  { printf '\n\033[1m▶ %s\033[0m\n' "$1"; }
ok()   { printf '  \033[32m✓\033[0m %s\n' "$1"; }
warn() { printf '  \033[33m!\033[0m %s\n' "$1"; }
die()  { printf '  \033[31m✗ %s\033[0m\n' "$1"; exit 1; }

if [ "$MODE" = "full" ]; then
# --- 1) preflight ----------------------------------------------------------
say "Preflight"
command -v git >/dev/null 2>&1 || die "git is required"
maybe_install() { # bin formula
  local bin="$1" formula="$2"
  command -v "$bin" >/dev/null 2>&1 && { ok "$bin present"; return 0; }
  if command -v brew >/dev/null 2>&1; then
    read -r -p "  Install $bin via Homebrew? [y/N] " a
    case "$a" in [yY]*) brew install "$formula" && ok "installed $bin" ;; *) warn "skipped $bin" ;; esac
  else
    warn "$bin missing and Homebrew not found — install it (brew install $formula)"
  fi
}
maybe_install gh gh
command -v gh >/dev/null 2>&1 || die "gh is required to clone private repos — install it, then re-run"
maybe_install node node   # optional, for the JS/React projects

# --- 2) GitHub auth --------------------------------------------------------
say "GitHub auth"
if ! gh auth status 2>&1 | grep -q "$GH_USER"; then
  warn "logging in as $GH_USER…"
  gh auth login --hostname github.com --git-protocol https --web || die "gh auth login failed"
fi
gh auth switch --user "$GH_USER" >/dev/null 2>&1 || true
gh auth setup-git >/dev/null 2>&1 || true
who="$(gh api user --jq .login 2>/dev/null || true)"
[ "$who" = "$GH_USER" ] && ok "gh = $GH_USER" || die "active gh = ${who:-none}, expected $GH_USER"

# --- 3) umbrella -----------------------------------------------------------
say "Umbrella → $UMBRELLA"
if [ -d "$UMBRELLA/.git" ]; then
  git -C "$UMBRELLA" pull --ff-only >/dev/null 2>&1 && ok "pulled" || warn "pull skipped (local changes?)"
else
  gh repo clone "$GH_USER/EMN_labOS" "$UMBRELLA" >/dev/null 2>&1 && ok "cloned" || die "clone failed"
fi

# --- 4) git identity + hooks (global) --------------------------------------
say "git identity + hooks"
git config --global user.name "$NAME"
git config --global user.email "$EMAIL"
git config --global core.hooksPath "$HOOKS"
ok "name / email / hooksPath set"

# --- 5) private config repo ------------------------------------------------
# Must precede BOTH the project clones (it carries the clone list) and the ~/.claude restore
# (it carries home-claude.local/). Needs gh auth, so it never runs in --config-only.
say "Private config → $CONFIG_DIR"
LABOS_CONFIG_REPO="$CONFIG_REPO" LABOS_CONFIG_DIR="$CONFIG_DIR" LABOS_UMBRELLA="$UMBRELLA" \
  bash "$UMBRELLA/scripts/labos-config.sh" clone || warn "config repo unavailable — continuing"
if [ -d "$CONFIG_DIR" ]; then
  LABOS_CONFIG_REPO="$CONFIG_REPO" LABOS_CONFIG_DIR="$CONFIG_DIR" LABOS_UMBRELLA="$UMBRELLA" \
    bash "$UMBRELLA/scripts/labos-config.sh" restore
fi

# --- 6) projects -----------------------------------------------------------
say "Projects"
clone_repo() { # url bucket-dir slug
  local url="$1" bucket="$2" slug="$3" dest="$UMBRELLA/$2/$3"
  mkdir -p "$UMBRELLA/$bucket"
  if [ -d "$dest/.git" ]; then
    git -C "$dest" pull --ff-only >/dev/null 2>&1 && ok "$slug (pulled)" || ok "$slug (exists)"
  elif git clone "$url" "$dest" >/dev/null 2>&1; then
    ok "$slug → $bucket/"
  else
    warn "$slug clone failed ($url)"
  fi
}
# The clone list is INERT DATA, never sourced: bootstrap does not execute a file it just
# fetched from a repo. Format: <url>TAB<bucket-dir>TAB<slug>, '#' comments, blank lines skipped.
if [ -f "$CLONE_LIST" ]; then
  n=0
  while IFS="$(printf '\t')" read -r url bucket slug || [ -n "${url:-}" ]; do
    # A clone list checked out with CRLF endings leaves \r on the last field, and the slug then
    # becomes an invalid path.
    url="${url%$'\r'}"; slug="${slug%$'\r'}"
    case "${url:-}" in ''|'#'*) continue ;; esac
    [ -n "${bucket:-}" ] && [ -n "${slug:-}" ] || { warn "malformed clone-list row: ${url}"; continue; }
    clone_repo "$url" "$bucket" "$slug"; n=$((n+1))
  done < "$CLONE_LIST"
  ok "$n row(s) from $(basename "$CLONE_LIST")"
else
  warn "no clone list at $CLONE_LIST — no projects cloned."
  warn "  It lives in the private config repo ($CONFIG_REPO). Without it this machine has the"
  warn "  umbrella and nothing else."
fi

# --- 7) private registry entries ------------------------------------------
# Each private project repo carries its own project-os/registry-entry.md; the umbrella
# assembles the gitignored registry.local/ from the clones it just made.
if [ -x "$UMBRELLA/scripts/collect-local-registry.py" ] || [ -f "$UMBRELLA/scripts/collect-local-registry.py" ]; then
  say "Private registry entries"
  python3 "$UMBRELLA/scripts/collect-local-registry.py" || warn "registry.local assembly reported problems"
fi

fi  # end full-only (preflight + auth + umbrella + identity + config repo + projects)

# --- 8) global Claude config (~/.claude) -----------------------------------
# Restored from two snapshots: home-claude/ (public, tracked in the umbrella) +
# home-claude.local/ (gitignored — the CLAUDE.md/memory that name work orgs; restored from the
# private config repo in step 5, or already on disk in --config-only mode).
say "Claude config (~/.claude)"
SNAP_PUB="$UMBRELLA/home-claude"
SNAP_LOC="$UMBRELLA/home-claude.local"
if [ -d "$SNAP_PUB" ] || [ -d "$SNAP_LOC" ]; then
  mkdir -p "$CLAUDE_DIR"
  bak="$CLAUDE_DIR/backups/pre-bootstrap-$ts"; mkdir -p "$bak"
  find_src() { for root in "$SNAP_LOC" "$SNAP_PUB"; do [ -e "$root/$1" ] && { echo "$root/$1"; return; }; done; }
  restore() { # rel — prefers the .local copy when a file exists in both
    local rel="$1" src dst="$CLAUDE_DIR/$1"
    src="$(find_src "$rel")"; [ -n "$src" ] || return 0
    [ -e "$dst" ] && { mkdir -p "$(dirname "$bak/$rel")"; cp -R "$dst" "$bak/$rel" 2>/dev/null || true; }
    if [ -d "$src" ]; then
      # PRUNE: a restore is authoritative — stale files left from a previous machine state
      # must not survive (the old additive cp -R let retired agents/commands live forever).
      if command -v rsync >/dev/null 2>&1; then
        mkdir -p "$dst"; rsync -a --delete "$src/" "$dst/"
      else
        rm -rf "$dst"; mkdir -p "$dst"; cp -R "$src/." "$dst/"
      fi
    else
      mkdir -p "$(dirname "$dst")"; cp "$src" "$dst"
    fi
    ok "restored $rel (pruned)"
  }
  for f in CLAUDE.md statusline.sh settings.json; do restore "$f"; done
  # mcp-accounts.json: the published snapshot is a single label-keyed entry; a live machine may
  # hold several UUID-keyed accounts. Restoring would collapse them (and mislabel sessions), so
  # only seed it when the destination is absent or trivially small.
  if [ ! -f "$CLAUDE_DIR/mcp-accounts.json" ]; then
    restore mcp-accounts.json
  else
    warn "mcp-accounts.json present — left untouched (snapshot would collapse multi-account state)"
  fi
  for d in commands agents; do restore "$d"; done
  chmod +x "$CLAUDE_DIR/statusline.sh" 2>/dev/null || true
  msrc="$(find_src memory)"
  if [ -n "$msrc" ]; then mkdir -p "$CLAUDE_DIR/$MEM_REL"; cp -R "$msrc/." "$CLAUDE_DIR/$MEM_REL/"; ok "restored memory"; fi
  if [ ! -d "$SNAP_LOC" ]; then
    warn "home-claude.local/ absent — global CLAUDE.md + memory not restored."
    [ "$MODE" = "full" ] && warn "  It comes from the private config repo; check step 5 above."
  fi
  ok "backed up prior config to $bak"
else
  warn "no snapshot found — skipping config restore"
fi

# Symlink umbrella commands so /personal-init and /labos-replicate are available globally.
# Git Bash's ln -s copies unless MSYS asks for native links (allowed once Developer Mode is on);
# a copy goes stale when the umbrella's command changes. Elsewhere the variable is ignored.
export MSYS=winsymlinks:native
mkdir -p "$CLAUDE_DIR/commands"
for c in personal-init labos-replicate catalog-sync; do
  # Commands migrated to skills in the 2026-08 rebuild; support BOTH layouts so a fresh machine
  # gets the global entry points either way. personal-init MUST stay globally reachable — it is
  # what you run before you are inside any repo.
  if [ -f "$UMBRELLA/.claude/commands/$c.md" ]; then
    ln -sfn "$UMBRELLA/.claude/commands/$c.md" "$CLAUDE_DIR/commands/$c.md" && ok "linked /$c (command)"
  elif [ -f "$UMBRELLA/.claude/skills/$c/SKILL.md" ]; then
    mkdir -p "$CLAUDE_DIR/skills"
    ln -sfn "$UMBRELLA/.claude/skills/$c" "$CLAUDE_DIR/skills/$c" && ok "linked /$c (skill)"
  else
    warn "/$c not found as command or skill — global entry point missing"
  fi
done

# --- 9) finalize -----------------------------------------------------------
if [ "$MODE" = "full" ]; then
  say "Finalize"
  bash "$UMBRELLA/scripts/personal-init.sh" || true
  # Post-install assertion — a bootstrap that "succeeds" without the wall is the worst outcome.
  # identities.local is part of the wall, not an optional extra: the hooks read it on every
  # commit and BLOCK when it is missing. A machine with hooks but no identities.local cannot
  # commit at all, so reporting success there is the exact failure Phase B set out to remove.
  hp="$(git config --global core.hooksPath 2>/dev/null || true)"
  if [ -z "$hp" ] || [ ! -f "$hp/pre-commit" ] || [ ! -f "$hp/pre-push" ]; then
    die "identity wall NOT standing: core.hooksPath='$hp' has no pre-commit/pre-push. Fix before committing anything."
  fi
  if [ ! -f "$hp/identities.local" ]; then
    die "identity wall INCOMPLETE: $hp/identities.local is missing, so every commit will be
     blocked. It lives in the private config repo ($CONFIG_REPO) — check step 5, then run:
       bash $UMBRELLA/scripts/labos-config.sh clone && bash $UMBRELLA/scripts/labos-config.sh restore"
  fi
  ok "identity wall verified: core.hooksPath=$hp (pre-commit + pre-push + identities.local)"
else
  say "Config-only restore complete"
fi

# --- 10) next steps --------------------------------------------------------
[ "$MODE" = "full" ] || { ok "ran --config-only (auth/clone/projects skipped)"; exit 0; }
say "Next steps (manual)"
cat <<EOF
  • Claude app → account switcher → select the 'Personal' connector group
  • vercel login          (personal email) — if deploying
  • npm login             — only if you publish packages
  • flutter install       — required for Qari (https://docs.flutter.dev)
  • Check clone-list drift: python3 $UMBRELLA/scripts/check_clone_list.py
EOF
ok "bootstrap complete"
