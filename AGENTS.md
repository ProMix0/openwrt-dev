<!-- bmad:context -->
<!-- Verified 2026-12-05 against 47f1955e (workspace HEAD). Managed by bmad-project-context; edits inside this block are replaced on refresh. Keep anything you want preserved outside the markers. -->

## openwrt-dev

LLM-assisted OpenWrt/Linux development workspace. Real source lives in per-feature worktree checkouts under `worktrees/`, driven off a shared bare clone `openwrt/`; the root holds orchestration scripts, rule files, and read-only reference trees.

## Policy

- Never create commits — not in this repo, not in any worktree. No `git commit`, `rebase`, `amend`, or `cherry-pick`; leave all changes uncommitted.
- PRs and pushes are out of agent scope — never open or comment on PRs, never `git push`; hand the change summary to the human for submission.
- `init.sh` and `sync.sh` are human-run only — never execute them. (`sync.sh` fetches every remote in `remotes.csv`, then pushes all branches to the ProMix0/openwrt `repo` fork.)
- Never modify root content (`*.sh`, `remotes.csv`, `.gitignore`, `_bmad/`, `.agents/`, `.opencode/`, `AGENTS.md` itself) unless the human asks.
- Never hardcode machine-, count-, or version-specific values (core counts, tool versions, exact boards/targets) — use dynamic or relative forms or leave the fact to the verifying command; hardcoded numbers go stale.
- Never deviate from the user's instructions silently — if your findings suggest a different path, stop and ask first; the human can clarify the project context faster than any research.
- Agent must not take correcting messages from human as approvals.
- Build only via `./build.sh <worktree> [targets]` — no plain `make` in a worktree.

## Where things are

- OpenWrt bare clone: `openwrt/` — repo-wide git ops via `git --git-dir openwrt ...`
- Source worktrees: `worktrees/<featurename>/` — one per feature (see Workflow).
- Reference trees (gitignored, read-only): `reference/` — `linux/` mainline and `rtl8198d/` vendor SDK; never edit, commit, or push there; details in `reference/README.md`.
- Shared build caches (wired into each worktree's `.config`): `artifacts/dl/` downloads, `artifacts/ccache/`
- Remote list: `remotes.csv`

## Workflow — one feature, one worktree

- Asked to implement a feature? First create its worktree from the workspace root: `./add_tree.sh <featurename>` → source at `worktrees/<featurename>/`. All work for that feature lives only in that tree; never start new feature work inside an existing one.
- When the code is ready for testing, **stop and notify the user** — the user runs builds on a live board and returns feedback; never treat untested code as done or iterate against hardware yourself.

## Running and verifying

- Worktree git ops: `git -C worktrees/<name> ...`. Build via `./build.sh <name> [targets]`, not plain `make`.
- Bare-clone ops from root: `git --git-dir openwrt <cmd>` (e.g. `git --git-dir openwrt worktree list`).
- Building in worktrees is normal agent activity; images land in `worktrees/<name>/bin/targets/`.
- Default validation is a full build for the Eltex RG-5520G (Realtek MIPS) board — don't switch the target board/subtarget/profile unless the user says otherwise.
- `add_tree.sh` pulls upstream `master` (fresh trees don't start from local `main`) and seeds `.config`, including the pointers to the shared caches in `artifacts/` — never drop those; read the script for its current seed set instead of relying on memory.

## Reviewing changes

- Check `git -C worktrees/<name> status` and review uncommitted edits with `git -C worktrees/<name> diff` — the tree is not always clean.
- Review committed changes with `git -C worktrees/<name> diff <base>...HEAD` — three-dot shows only this branch's changes since its last commit shared with the base. List them with `git -C worktrees/<name> log <base>..HEAD`.
- Plain local `master` may lag upstream OpenWrt, and tracking refs can point into this worktree's own history. For a current baseline, `git -C worktrees/<name> fetch openwrt` first (never `sync.sh`/`init.sh`), then diff against `openwrt/main` — the true upstream ref here.

## Conventions that differ from defaults

- Comments say why, not what — drop any comment that restates the code and reword wordy ones, but only in code you write or change; leave untouched comments alone, comment churn bloats patch diffs.
- Bare `openwrt/` holds no working tree — never edit source there; real files are in worktrees.
- Plain `git` at the workspace root targets this repo, not OpenWrt. Bare clone: `git --git-dir openwrt`; a worktree: `git -C worktrees/<name>`.
- Worktree and `reference/` content is gitignored here — root `git status` never shows it; check with `git -C worktrees/<name> status`.

<!-- /bmad:context -->
