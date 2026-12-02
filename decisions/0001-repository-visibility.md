# ADR 0001: Repository visibility

- Status: accepted
- Date: <2026-12-02>

## Context
Branch protection and rulesets on a free GitHub plan work only in public repositories. The repo is also a learning portfolio.

## Decision
The repository is public

## Consequences
- Everything committed is world-readable, so a secrets scan runs before every push to a public repo.
- <If private: branch protection cannot be enforced; process discipline replaces it.>
