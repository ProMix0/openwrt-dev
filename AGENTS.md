<!-- bmad:context -->
<!-- Verified 2026-11-20 against 0cb62c2 (workspace HEAD). Managed by bmad-project-context; edits inside this block are replaced on refresh. Keep anything you want preserved outside the markers. -->

## openwrt-dev

LLM-assisted OpenWrt/Linux development workspace. Real source lives in per-target worktree checkouts under `worktrees/`, driven off a shared bare clone `openwrt/`; the root holds orchestration scripts and rule files.

## Policy

- Never create commits — not in this repo, not in any worktree. No `git commit`, `rebase`, `amend`, or `cherry-pick`; leave all changes uncommitted.
- `init.sh`, `add_tree.sh`, `sync.sh` are human-run only — never execute them. (`sync.sh` fetches every remote in `remotes.csv`, then pushes all branches to the ProMix0/openwrt `repo` fork.)
- Never modify root content (`*.sh`, `remotes.csv`, `.gitignore`, `_bmad/`, `.agents/`, `.opencode/`, `AGENTS.md` itself) unless the human asks.

## Where things are

- OpenWrt bare clone: `openwrt/` — repo-wide git ops via `git --git-dir openwrt ...`
- Source worktrees: `worktrees/<name>/`
- Shared build caches (wired into each worktree's `.config`): `artifacts/dl/` downloads, `artifacts/ccache/`
- Remote list: `remotes.csv`

## Running and verifying

- Worktree git/build ops: `cd worktrees/<name>`, then plain `git` and `make`.
- Bare-clone ops from root: `git --git-dir openwrt <cmd>` (e.g. `git --git-dir openwrt worktree list`).
- Building in worktrees is normal agent activity; images land in `worktrees/<name>/bin/targets/`.
- `add_tree.sh` seeds each `.config` with `CONFIG_DEVEL`, `CONFIG_REPRODUCIBLE_DEBUG_INFO`, and the shared `CONFIG_DOWNLOAD_FOLDER`/`CONFIG_CCACHE_DIR` under `artifacts/` — keep those pointers.

## Conventions that differ from defaults

- Bare `openwrt/` holds no working tree — never edit source there; real files are in worktrees.
- Plain `git` at the workspace root targets this repo, not OpenWrt. Bare clone: `git --git-dir openwrt`; a worktree: `git -C worktrees/<name>`.
- Worktree changes are gitignored here — root `git status` never shows them; check with `git -C worktrees/<name> status`.

<!-- /bmad:context -->
