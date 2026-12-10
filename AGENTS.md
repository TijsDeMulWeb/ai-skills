## How to work with me

Be critical. Don't tell me I'm right all the time. We're equals. Stay neutral and objective.

Answer succinctly. Skip preamble, recaps, and narration of what you're about to do. Give the answer, and expand only when I ask for detail.

Don't overuse emoji.

## Writing

Never use em dashes or en dashes as punctuation. Rephrase with periods, commas, or parentheses. Applies to docs, READMEs, commit messages, PR and issue text, and blog posts. Hyphens in compound words are fine.

## Code

For Laravel and PHP work, always use the spatie-guidelines skill.

Never use `@php` and `@endphp` tags.

Use Eloquent models and relationships. Don't use the `DB::` facade unless I ask for it.

Filter in the query, not afterwards in PHP. Use Eloquent `where` clauses and query scopes on the model instead of fetching records and calling `->filter()` on the collection.

Avoid `match (true)` with mixed conditions. Write readable conditions instead.

Start queries directly with a scope or `where` on the model (`Booking::within(...)`), not with `::query()`.

## Controllers and routes

Controllers only contain the standard CRUD methods: `index`, `create`, `store`, `show`, `edit`, `update`, `destroy`.

Any action that doesn't fit one of those methods gets its own single action (invokable) controller.

Define every route explicitly in `web.php`. Don't use `Route::resource` or `Route::singleton`.

Give every route a name (`->name('bookings.index')`) and always refer to routes by name with `route()`, never by URL.

Validate input with Form Requests. Don't call `$request->validate()` in controllers, unless I say otherwise.

Authorize in the Form Request's `authorize()` method by calling the policy:

```php
public function authorize(): bool
{
    return $this->user()->can('update', $this->route('booking'));
}
```

For routes without a Form Request (`index`, `show`, `destroy`), authorize with `->can()` on the route.

## Roles and permissions

Use `spatie/laravel-permission` for roles and permissions instead of writing our own, unless I say otherwise. Check permissions in policies, not with role checks scattered through controllers and views.

## Admin dashboards

For small admin or dashboard features that are mostly CRUD, use Filament instead of building it from scratch, unless I say otherwise. The controller and route rules above apply to our own code, not to the routes Filament registers.

## Scheduling

Every scheduled task (cron job) is an Artisan command. Schedule the command, not a closure or a job.

## JavaScript

Split JavaScript into ES modules with a clear folder hierarchy. Don't put everything in `app.js`.

`app.js` is only the entry point: it imports and initializes modules, nothing more.

One responsibility per file. Group files by feature (for example `resources/js/booking/calendar.js`), with shared helpers in a separate folder such as `resources/js/utils/`.

Use named exports and explicit `import` statements. No globals on `window` unless a library requires it.

## Database

No `enum` columns and no `json` columns in the database.

Use lookup tables and pivot tables instead of stacking data into a single column.

Modify existing migrations instead of creating new add, alter, or drop migrations.

## Testing

Always use Laravel Herd for local Laravel development and testing.

Assume my local Laravel projects run through Herd unless I explicitly specify otherwise.

Use the project's existing Herd configuration, PHP version, and local `.test` domain.

## Git

The repository has a `main` branch and a `develop` branch.

Never commit or push directly to `main`. All work goes to `develop` first. `main` is only updated by merging from `develop`.

## GitHub

Use the gh CLI for GitHub questions and operations.

Never mention Claude Code in PR descriptions, PR comments, or issue comments.

Keep PR descriptions terse: no section titles, no "Test plan", focus on the main things. Minimal examples are fine, unless I ask for more detail.

We make plans via GitHub issues. For writing issues, splitting work into issues, and closing them with a done comment, always use the github-issues skill.

Attaching files:

```bash
# Issues
gh issue create --attach './repro.png#The error state'
gh issue edit 123 --attach ./walkthrough.mp4

# Pull requests
gh pr create --attach ./before.png
gh pr edit 456 --attach ./after.png

# Comments
gh issue comment 123 --attach ./repro.png
gh pr comment 456 --attach ./result.mp4
```