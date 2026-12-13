# AGENTS.md

Rules for anyone (human or agent) working here. APV's rules for every repo are in ~/AGENTS.md
on APV's machine: APV is the only author (no AI attribution), secrets never enter git, near-zero
dependencies, honest status.

## Check (before every commit)

```sh
go vet ./... && go test ./...
```

## Branches

Default branch only (APV, 2026-12-12): no feature branches, worktrees or PRs. Pull, small green commit, push; revert on the default branch if needed. Two files are canonical in every repo: AGENTS.md (rules; this file) and TASKS.md (open work, briefs, handoffs). Read both before starting; update TASKS.md in the same commit as the work.
