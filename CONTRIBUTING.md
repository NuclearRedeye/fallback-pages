# Contributing

## Tickets
- **Where:** GitHub Issues; sub-issues for tasks. Issues may progress
  tickets in other repositories.
- **Linking:** PR body has `Refs #<n>`, or `Closes #<n>` for the PR that
  meets the last proof; branch is `<type>/<n>-<slug>`.
- **Fetching:** `gh issue view <n> --json title,body,parent`
- **Structure:** the title states the intent, as an outcome. The body
  starts with a `Progresses:` line: requirement IDs on top-level issues,
  parent proofs (`#<parent> P1, P2`) on sub-issues, or `none` and why.
  Then one or two paragraphs, an optional `Not:` line, and a `## Proof`
  checklist labelled `P1`, `P2`. A parent closes when its own proofs pass.

## Definition of done
- [ ] Every proof is ticked, with a link to its evidence.
- [ ] Reviewed and merged to `main`.
- [ ] Image published to GHCR (merging to `main` does this).
- [ ] Docs, ADRs and requirements updated where the change affects them.
