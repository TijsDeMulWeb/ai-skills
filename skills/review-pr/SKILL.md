---
name: review-pr
description: Review and merge pull requests in my own projects. Use when asked to review a PR, review a pull request, merge a PR, ship to main, or when given a GitHub PR URL to review. Also triggers on 'review this PR', 'check this pull request', 'merge this' or '/review-pr'. Uses gh CLI for all GitHub operations.
---

# Review PR

Review a pull request against the issue it implements, check CI, and merge it into `develop`. Merging `develop` into `main` only happens when I ask for it.

Branch rules: feature PRs go to `develop`. Nothing is ever merged into `main` except `develop`, and only on my request.

## 1. Fetch the PR and its issue

```bash
gh pr view <number> --json number,title,body,baseRefName,headRefName,files,additions,deletions,statusCheckRollup,closingIssuesReferences
gh pr diff <number>
```

Find the linked issue: first `closingIssuesReferences`, otherwise a `#123` in the PR body or the branch name. Then read it:

```bash
gh issue view <issue> --json number,title,body,comments
```

If there is no linked issue, say so and review against the PR description only.

## 2. Check the base branch

The base must be `develop`. If a feature PR targets `main`, stop and say so. Offer to retarget it with `gh pr edit <number> --base develop`.

## 3. Check against the issue

Issues follow the github-issues skill: they have **Acceptance criteria**, **Out of scope** and **Proof** sections. For each item:

- **Acceptance criteria**: for every checkbox, say met or not met, with evidence (`file:line`, a test name, or what the diff shows). A criterion without evidence counts as not met.
- **Out of scope**: flag changes in the diff that the issue said not to do, or unrelated changes.
- **Proof**: check that a screenshot exists in the issue's done comment or in the PR. Missing proof is a finding.

## 4. Review the code

Run the review lanes from the review-code skill, `references/lanes.md` (next to this skill: `../review-code/references/lanes.md`). Follow its "Running the lanes" section and give each lane the diff from step 1. Name every lane that was skipped.

Report only. Do not push fixes onto the PR branch unless I ask.

## 5. Report the verdict

Give me a short verdict in the conversation:

- Acceptance criteria: met / not met per item
- Findings grouped as **Security**, **Correctness**, **Conventions**
- CI status
- Verdict: ready to merge, or what blocks it

If anything blocks, also post the findings on the PR. These are usually my own PRs and GitHub does not allow requesting changes on your own PR, so use a comment:

```bash
gh pr comment <number> --body-file /tmp/review-<number>.md
```

Then stop.

## 6. Merge into develop

Only when all acceptance criteria are met, there are no blocking findings, and every CI check is green (`statusCheckRollup`). If CI is pending or failing, say so and stop.

```bash
gh pr merge <number> --squash --delete-branch
```

GitHub only auto-closes issues on merges into the default branch, so a merge into `develop` may leave the issue open. After merging:

- If the issue has no done comment yet, add one following the github-issues skill.
- Close the issue: `gh issue close <issue>`.
- Tick the issue in its parent issue's task list, if there is one.

No thank-you comments. Never mention Claude or Claude Code.

## 7. Ship develop to main, only when I ask

**Never merge into `main` unless I explicitly ask in this conversation.** Merging a PR into `develop` is not a request to ship.

When I ask:

1. Check that CI on `develop` is green.
2. Open a PR from `develop` to `main`. Body: a terse list of the issues and PRs included since the last merge into `main`.

   ```bash
   gh pr create --base main --head develop --title "Release <date or version>" --body-file /tmp/release.md
   ```

3. Merge with a merge commit, not a squash, so `main` and `develop` keep the same history. Do not delete the branch.

   ```bash
   gh pr merge <number> --merge
   ```

4. Tag a release only if the repo already uses tags (`gh release list --limit 1`). Then bump minor for new features and patch for fixes. Never bump major without asking me first.

   ```bash
   gh release create <tag> --title "<tag>" --generate-notes --target main
   ```
