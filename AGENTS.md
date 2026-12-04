# AGENTS.md — AutomatedFim

Working rules for the agents in this repository. Code, identifiers and commit messages
are in English; documentation is in English too.

## Source of truth

- `README.md` — what FIM is, how to install it, how to configure it and how to contribute.
- `Cargo.toml` — dependencies, edition and package version.
- `.github/workflows/` — the real CI gates.
- `config/` — sample configuration per platform.
- `test/` — unit and system tests.

There is no `docs/PLAN.md` or `docs/REGLAS.md`. If they are added, they become
source-of-truth documents and must be read before touching code.

Before changing anything, read the README, `Cargo.toml` and the related workflow. If the
change contradicts documented behavior, touches a security decision or changes the
monitoring configuration, stop and ask the owner.

## Agent Forge pipeline

This repository follows the Agent Forge pipeline:

1. **Analyst** (`analyst`, `oca` profile) — reads the request, the README, the code and
   the configuration, and opens an issue with requirements, acceptance criteria,
   authorized rules and context. Then dispatches the developer with
   `agent-forge-dispatch <issue>`.
2. **Developer** (`developer`) — implements in its own worktree per issue, writes the
   test first when the change allows it, runs the gates and leaves a draft PR with
   `Closes #<issue>`. It does not merge.
3. **Reviewer** (`agent-forge-reviewer`, `ocr` profile) — reviews the issue and the PR at
   the pinned SHA, checks the authorized rules, checks the CI evidence and posts a
   verdict. It does not edit code or rules.
4. **Analyst** — after APPROVE, verifies the issue, the gates and the `Closes` line and
   merges. Then removes the issue worktree to keep the repository clean.

The developer does not merge. The reviewer does not accept rule changes on its own.
Product, security and behavior decisions remain with the owner.

Issue worktrees are ephemeral: one per issue. A new change starts with a new issue and a
new worktree.

## Authorized rules

The analyst declares in the issue which rules or documents the change may modify. This
repository has no `docs/REGLAS.md`; `AGENTS.md` and the security behavior are the project
contract. Any change outside the authorized list is a blocker.

## Gates

The hard CI gates are:

```sh
cargo build
cargo test
```

Additional review when `cargo` is available:

```sh
~/.cargo/bin/cargo clippy --all-features
~/.cargo/bin/cargo audit
```

- CI runs on every push to the branch. Check the run for the pinned SHA, not only the
  PR checks.
- CI is a hard gate: the reviewer does not approve with red or pending checks and the
  analyst does not merge. If the failure is caused by the change, it goes back to the
  developer; if it is infrastructure or needs the owner, it is commented on the PR and
  the owner decides.
- `cargo` is at `~/.cargo/bin/cargo` and may not be on `PATH`. This machine is Alpine:
  local builds and tests can differ from Ubuntu and RHEL. Use cargo for general checks
  and treat the CI run at the pinned SHA as the final evidence; say when a local result
  is not representative.
- The tests in `test/system/` need root, auditd and a real installation. Run them when
  the change touches monitoring, audit, the database, indexers or the service; if that
  is not possible, rely on CI and say so.
- Never weaken monitoring or security checks to make a test pass.

## Conventions

- Typed, safe Rust. Do not introduce `unsafe` without justifying it and getting owner
  approval.
- Conventional Commits: `test:`, `feat:`, `fix:`, `refactor:`, `docs:`, `chore:`.
- One commit per coherent step. Never use `git add -A` or stage unrelated files.
- The version lives in `Cargo.toml`. Bump it when the change is user-visible or when the
  owner asks. Tags and releases are created only when the owner confirms them.
- No secrets, tokens or credentials in the repository.

## Human gates

- Behavior, security or monitoring configuration changes.
- New integrations or dependencies with operational impact.
- Version, tag and release.
- Any doubt about the scope of the issue.
