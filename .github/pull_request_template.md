# Pull request

## Handoff

- Issue: #<number>
- Requirements and context: <issue link>
- Author: developer
- Base SHA: <base branch sha>

## What changed

<One or two sentences.>

Closes #<number>

## Tests and gates

```sh
cargo build
cargo test
```

- [ ] `cargo build` is green.
- [ ] `cargo test` is green.
- [ ] CI for the reviewed SHA is green.
- [ ] `~/.cargo/bin/cargo clippy --all-features` and `~/.cargo/bin/cargo audit` were
      reviewed when available.
- [ ] No new warnings.
- [ ] `Cargo.toml` version updated when the change requires it.
- [ ] Every acceptance criterion in the issue has a test or evidence.
- [ ] This PR contains `Closes #<issue>` and links the issue.
- [ ] Behavior or security changes are inside the issue's authorized rules.
- [ ] The PR stays in draft until the change is finished.

## Review

When the change is ready, run `gh pr ready`. The gate requests the review from the
reviewer bot. Do not call the reviewer by hand.

## Merge

The developer does not merge. After APPROVE and green CI, the analyst verifies the issue
and merges with the project convention.
