---
name: github-issues
description: Use when planning work as GitHub issues: splitting a feature or plan into issues, writing or rewriting an issue, or closing one with a done comment.
---

# GitHub issues

We plan work as GitHub issues. Every issue is a work order: a cheaper model (for example Sonnet) with no access to this conversation must be able to open it and start coding right away, and the owner must be able to read it in one minute. Every issue has the same structure, whatever its size.

## 1. Research before writing

Never write issues from the conversation alone. First look at the code:

- Find the files, models, routes, controllers, views and tests the work touches. Note their real paths.
- Check what already exists that can be reused (scopes, components, policies, helpers).
- Check the repo's existing labels (`gh label list`) and open issues (`gh issue list`) to avoid duplicates.

Make every decision now. The issue may not contain open choices like "either X or Y" or "maybe". If a decision belongs to the owner, ask before creating the issue.

## 2. Split the work

One issue is one vertical slice: a change the owner can see or test on its own, finished in one session.

- Split by behaviour, not by layer. "Customer can cancel a booking" is one issue. "Migration", "controller" and "view" as three issues is wrong.
- Too big: more than about 8 steps under Approach, or more than one page or flow to verify. Split it.
- Too small: no visible or testable result of its own. Merge it into the issue it serves.
- When the plan has 3 or more issues, also create one parent issue that lists them as a task list in order, with a one-line summary of the whole feature.

Before creating anything, show the owner the split: numbered titles with one line each, plus dependencies. Create the issues after the owner agrees, unless they already said to go ahead.

## 3. Issue template

Title: `<Area>: <what changes, imperative>`, for example `Bookings: let customers cancel a booking`. Max about 70 characters.

Body, always all sections, always in this order. Write `None` in a section that is empty rather than dropping it.

```markdown
## Goal
One to three sentences: what changes for the user and why.

## Context
Current situation in a few bullets, with real file paths.
- `app/Models/Booking.php` has no cancelled state yet
- Bookings overview: `resources/views/bookings/index.blade.php`

## Approach
Numbered, concrete steps. Name the files to create or change, class names, route names and methods.
1. Add `cancelled_at` to the bookings migration `database/migrations/..._create_bookings_table.php`
2. Create `App\Http\Controllers\CancelBookingController` (invokable)
3. Route `POST /bookings/{booking}/cancel`, name `bookings.cancel`
4. ...

## Out of scope
What this issue deliberately does not do, so the executor does not drift.

## Acceptance criteria
- [ ] Testable statements, each checkable as yes or no
- [ ] Feature test covers the happy path and the forbidden case

## Proof
Which `.test` URL to open, which state to set up, and what the screenshot must show.

## Dependencies
Blocked by #12, or None.
```

### Rules for the content

- Put the project's conventions that apply to this issue explicitly in Approach (from AGENTS.md: Form Requests with policy authorization, single action controllers, named routes, no enum or json columns, edit existing migrations, Filament for small admin CRUD, and so on). The executor may not read AGENTS.md carefully, so do not rely on it.
- Approach says what and where, not full code. Short snippets only for a signature or query that is easy to get wrong.
- Write so it stands alone: no "as discussed", "see above", or references to this chat.
- Paths must exist, or be clearly marked as new files.
- Length follows the template, not the mood: a small issue has short sections, a big one gets split instead of growing past the limits above.
- No em dashes or en dashes as punctuation. Never mention Claude or Claude Code.

## 4. Check before creating

For every issue, answer yes to all of these, or fix it:

1. Could a model that has never seen this conversation start coding within two minutes?
2. Is every decision made?
3. Are all seven sections there, in order?
4. Can every acceptance criterion be checked as yes or no?
5. Does Proof name a URL and what the screenshot shows?

## 5. Create

Write each body to a temporary file and use `--body-file`, so markdown and backticks survive the shell:

```bash
gh issue create --title "Bookings: let customers cancel a booking" --body-file /tmp/issue-1.md --label feature
```

Create issues in dependency order, so later issues can reference real numbers under Dependencies. Only use labels that exist in the repo. Create the parent issue last, with the task list `- [ ] #12` pointing at the real numbers. Report back the list of created issues with their numbers and links.

## 6. Done comment

When an issue is finished, comment on it with the same structure every time, then close it:

```markdown
## Done
One or two sentences on what was built.

## Changes
- `path/to/file.php`: what changed

## Proof
(screenshot attached)

## Notes
Deviations from the Approach and why, or None.
```

Take the screenshot as described under Proof in the issue (open the project's `.test` URL in the browser, go to the page, screenshot the browser) and attach it:

```bash
gh issue comment 12 --body-file /tmp/done-12.md --attach ./proof.png
gh issue close 12
```

Tick the matching box in the parent issue's task list.
