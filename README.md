# Claude config

My agent setup: global instructions (`AGENTS.md`), status line and skills, synced to Claude Code and Codex with `sync.sh`.

Source of truth is `~/config/claude` on my Mac. `settings.json` and `agents/` are not in this repo.

99 skills in `skills/`.

## Workflow and GitHub

| Skill | What it does |
|---|---|
| [`audit-architecture`](skills/audit-architecture) | Run an application-wide, read-only architecture audit that finds materially useful simplifications in a codebase's data structures, state... |
| [`explain-changes`](skills/explain-changes) | Explain how the code on the current branch works, as an HTML page opened in the browser, written so someone can understand the change and review it. |
| [`github-issues`](skills/github-issues) | Use when planning work as GitHub issues: splitting a feature or plan into issues, writing or rewriting an issue, or closing one with a done comment. |
| [`master-build`](skills/master-build) | Keep a stable, installed build of a desktop app that the owner can use and test while agents keep working in the repository. |
| [`review-code`](skills/review-code) | Review all changed code against project conventions |
| [`review-pr`](skills/review-pr) | Review and merge pull requests in my own projects. |

## Laravel and PHP

| Skill | What it does |
|---|---|
| [`designing-spatie-rust-ports`](skills/designing-spatie-rust-ports) | Designs Spatie Rust APIs when porting PHP packages. |
| [`flare`](skills/flare) | Manage Flare error tracking and performance monitoring using the flare CLI. |
| [`laravel-cloud-ops`](skills/laravel-cloud-ops) | Day-to-day Laravel Cloud operations with the `cloud` CLI and the Cloud REST API, plus the conventions for setting up a new Cloud app. |
| [`laravel-inertia-react-structure`](skills/laravel-inertia-react-structure) | Frontend structure conventions for Laravel Inertia React applications based on Spatie's production practices. |
| [`laravel-lsp`](skills/laravel-lsp) (plugin) | Plugin |
| [`livewire-4`](skills/livewire-4) | Build Livewire 4 components and applications. |
| [`mailcoach`](skills/mailcoach) | Manage email marketing with the Mailcoach CLI, email lists, subscribers, campaigns, transactional emails, templates, automations, tags, and segments. |
| [`move-site-to-laravel-cloud`](skills/move-site-to-laravel-cloud) | End-to-end playbook for moving a Laravel or static site from a Forge/DigitalOcean server to Laravel Cloud, from preflight to decommissioning the old... |
| [`spatie-guidelines`](skills/spatie-guidelines) | Spatie's PHP, Laravel, JavaScript and Vue coding guidelines and conventions. |
| [`spatie-ops`](skills/spatie-ops) | Operate Spatie and Freek's hosting with private credentials. |
| [`spatie-package-skeleton`](skills/spatie-package-skeleton) | Guide for creating PHP and Laravel packages using Spatie's package-skeleton-laravel and package-skeleton-php templates. |
| [`speeding-up-laravel-tests`](skills/speeding-up-laravel-tests) | Use when Laravel/Pest test suites are slow, CI duration is growing, individual tests take seconds, or the user asks to speed up, optimize, or profile... |
| [`update-spatie-docs`](skills/update-spatie-docs) | Update Spatie package documentation on spatie.be by re-importing docs for a given repo. |

## Design and UI (Emil)

| Skill | What it does |
|---|---|
| [`emil-animations`](skills/emil-animations) | Animation for product interfaces, when to animate (and when not to), easing, duration, springs, enter/exit transitions, and performance. |
| [`emil-ask-emil`](skills/emil-ask-emil) | A router over the design engineering skills. |
| [`emil-ask-lapse`](skills/emil-ask-lapse) | Answer questions about Lapse, the drop-in animation inspector that slows time, records takes, scrubs frames, names moments, diffs motion, and... |
| [`emil-borrow-a-brain`](skills/emil-borrow-a-brain) | Turn a person's or company's publicly available body of work (essays, blog, talk transcripts, newsletter, docs) into a skill that answers questions... |
| [`emil-build-a-tool`](skills/emil-build-a-tool) | Analyze what the user is actually trying to build and suggest the tool that gets them there, a means to an end, not the end itself. |
| [`emil-color`](skills/emil-color) | Working with color in CSS through OKLCH. |
| [`emil-component-design`](skills/emil-component-design) | Design React component APIs that are composable, predictable, and hard to misuse, composition over configuration, compound components,... |
| [`emil-design-foundations`](skills/emil-design-foundations) | Core visual design judgment, hierarchy, spacing, typography, color, layout, information architecture, interaction states, and UI copy, expressed as... |
| [`emil-design-system-docs`](skills/emil-design-system-docs) | Write design system documentation an AI agent can follow, a DESIGN.md or docs folder covering when to use which component, which variant applies... |
| [`emil-design-vocabulary`](skills/emil-design-vocabulary) | The precise design and UI vocabulary used on index.how/to/articulate, covering typography, color, iconography, layout, interaction, motion,... |
| [`emil-engineering-vocabulary`](skills/emil-engineering-vocabulary) | Reverse-lookup glossary that turns a vague description of a frontend engineering concept into its exact term ("the search waits until I stop typing"... |
| [`emil-forms-and-inputs`](skills/emil-forms-and-inputs) | Build forms, inputs, buttons, and controls that feel right, label association, 16px inputs to stop iOS zoom, focus states, validation timing,... |
| [`emil-get-creative`](skills/emil-get-creative) | Get unstuck on creative visual work. |
| [`emil-marketing-pages`](skills/emil-marketing-pages) | Design and build marketing surfaces, landing pages, blogs, docs sites, changelogs, with motion restraint, performance, and SEO built in. |
| [`emil-mobile-native`](skills/emil-mobile-native) | Make a web app feel native on a phone. |
| [`emil-performance`](skills/emil-performance) | Rules for making UI fast, virtualization, transition specificity, GPU compositing, preloading, lazy loading, layout-shift prevention, and keeping... |
| [`emil-prep-for-prod`](skills/emil-prep-for-prod) | Pre-launch sweep of a web app across nine lanes (accessibility, performance, mobile, forms, stability and states, motion, theming, content and... |
| [`emil-product-thinking`](skills/emil-product-thinking) | Twenty principles for deciding whether a product idea deserves to exist and what to build first, distilled from long-form interviews with people who... |
| [`emil-prototype`](skills/emil-prototype) | Explore an interface direction by building several genuinely different versions behind a live picker, instead of one hardcoded guess. |
| [`emil-surfaces`](skills/emil-surfaces) | Shadows, borders, gradients, depth, and dark-mode surface treatment for interfaces. |
| [`emil-touch-and-accessibility`](skills/emil-touch-and-accessibility) | Rules for making interfaces work on touch devices and for keyboard and screen-reader users, tap targets, hover vs touch, focus management, aria... |
| [`emil-typography`](skills/emil-typography) | Deep, prescriptive guidance for text on the web, font files and formats, variable-font axes and OpenType features, type scales, leading and... |
| [`emil-ui-polish`](skills/emil-ui-polish) | The invisible details that make interfaces feel finished, font rendering, layout-shift prevention, interaction states, hit areas, and structural... |
| [`emil-ui-review`](skills/emil-ui-review) | Review interface code the way a design engineer would, catch the spacing, motion, accessibility, and polish mistakes AI leaves behind. |
| [`emil-unslop-code`](skills/emil-unslop-code) | Strip the tells that mark code as AI-generated, narrated comments, try-catch theater, silent fallbacks, dead scaffolding, `as any`, then make the... |
| [`emil-unslop-design`](skills/emil-unslop-design) | Strip the visual tells that mark an interface as AI-generated, indigo gradients, glassmorphism, emoji feature grids, the centered-hero sameness, ... |
| [`emil-unslop-writing`](skills/emil-unslop-writing) | Strip the tells that mark prose as AI-written, then put a human voice back in. |
| [`emil-writing-skills`](skills/emil-writing-skills) | How to write skill files that actually change what an agent does, encode process not output, pair every rule with its why, be strict instead of... |

## Design and UI

| Skill | What it does |
|---|---|
| [`apple-design`](skills/apple-design) | Design skills for Apple platform UI, Liquid Glass, animations, game feel (haptics, sound, celebrations), UI prototyping, UX writing, SF Symbols, and... |
| [`code-snippet-images`](skills/code-snippet-images) | Generate beautiful code snippet images (PNG) for social media, tweets, LinkedIn, and documentation. |
| [`liquid-glass`](skills/liquid-glass) | Implement Liquid Glass design using .glassEffect() API for iOS/macOS 26+. |
| [`macos-app-design`](skills/macos-app-design) | Use when designing or building native macOS applications with SwiftUI or AppKit. |
| [`notch-ui`](skills/notch-ui) | Add a Dynamic Island-style notch UI to a macOS app. |
| [`react-best-practices`](skills/react-best-practices) | Provides React patterns for hooks, effects, refs, and component design. |
| [`settings-ui`](skills/settings-ui) | Build a proper macOS settings/preferences window with liquid glass support for macOS 26 (Tahoe). |
| [`swiftui-design`](skills/swiftui-design) | SwiftUI frontend visual design skill. |
| [`ui`](skills/ui) | Explore, build, and refine UI. |
| [`web-perf`](skills/web-perf) | Audit, diagnose, or optimize website loading and interaction performance, Core Web Vitals, and Lighthouse performance scores. |

## macOS

| Skill | What it does |
|---|---|
| [`auto-update`](skills/auto-update) | Add Sparkle auto-update support to a native macOS app. |
| [`build`](skills/build) | Build a native macOS app using xcodebuild from the command line. |
| [`macos-development`](skills/macos-development) | Comprehensive macOS development guidance including Swift 6+, SwiftUI, SwiftData, architecture patterns, AppKit bridging, and macOS 26 Tahoe APIs. |
| [`macos-patterns`](skills/macos-patterns) | Essential native macOS development patterns that web developers don't know about. |
| [`release`](skills/release) | Release a native macOS app to GitHub with DMG packaging and Sparkle appcast updates. |

## Cloudflare

| Skill | What it does |
|---|---|
| [`agents-sdk`](skills/agents-sdk) | Build, debug, or review Cloudflare Agents SDK applications using the agents package. |
| [`basin`](skills/basin) | Build and troubleshoot Cloudflare Basin analytics workflows with Basin Pipelines, Basin Catalog, and Basin SQL. |
| [`cloudflare`](skills/cloudflare) | Discover and choose Cloudflare products for apps, APIs, AI agents, storage, networking, and security. |
| [`cloudflare-email-service`](skills/cloudflare-email-service) | Implement or troubleshoot Cloudflare Email Sending and Email Routing integrations and their delivery configuration. |
| [`cloudflare-one`](skills/cloudflare-one) | Design, configure, troubleshoot, or review Cloudflare One Zero Trust and SASE deployments. |
| [`cloudflare-one-migrations`](skills/cloudflare-one-migrations) | Assess and plan migrations from existing VPN, SWG, or SASE platforms to Cloudflare One, including policy mapping, parity gaps, and rollout. |
| [`durable-objects`](skills/durable-objects) | Build, debug, or review Cloudflare Durable Objects code for persistent state and coordination. |
| [`k2`](skills/k2) | Build and troubleshoot Cloudflare K2 or K2 Streams durable logs. |
| [`nextjs-on-cloudflare`](skills/nextjs-on-cloudflare) | Build, migrate, and deploy Next.js apps on Cloudflare Workers with vinext. |
| [`openprovider-dns`](skills/openprovider-dns) | Read and change DNS zones hosted at Openprovider through its REST API, including its quirks (prio on original_record, one record change per call,... |
| [`sandbox-migrate-to-next`](skills/sandbox-migrate-to-next) | Migrate Cloudflare Sandbox apps from stable @cloudflare/sandbox to @cloudflare/sandbox@next (SDK 1.0 preview). |
| [`sandbox-next`](skills/sandbox-next) | Build or maintain Cloudflare Sandbox apps on @cloudflare/sandbox@next (SDK 1.0 preview). |
| [`sandbox-stable`](skills/sandbox-stable) | Build or maintain Cloudflare Sandbox apps on the stable @cloudflare/sandbox package. |
| [`turnstile-spin`](skills/turnstile-spin) | Set up, repair, or migrate to Cloudflare Turnstile bot verification in an existing frontend and backend, including server-side Siteverify. |
| [`workers-best-practices`](skills/workers-best-practices) | Cloudflare Workers best practices for production applications. |
| [`wrangler`](skills/wrangler) | Run or troubleshoot Wrangler CLI commands and configure Worker projects for local development, Previews, deployment, and Cloudflare resource... |

## Video (HyperFrames)

| Skill | What it does |
|---|---|
| [`general-video`](skills/general-video) | Author or edit a custom HyperFrames composition when no specialized workflow fits, or when BRIEF.md sets flow: companion. |
| [`hyperframes`](skills/hyperframes) | Mandatory entry point: read this first for any request to make, create, edit, animate, or render a video, animation, or motion graphic, including a... |
| [`hyperframes-animation`](skills/hyperframes-animation) | All animation knowledge for HyperFrames, atomic motion rules, multi-phase scene blueprints, scene transitions, broader motion-design techniques, AND... |
| [`hyperframes-audio`](skills/hyperframes-audio) | Use when audio already placed in a HyperFrames composition needs to be mixed: fade-in/fade-out, crossfade, track gain or volume, volume automation,... |
| [`hyperframes-cli`](skills/hyperframes-cli) | Use the HyperFrames CLI development loop: init, add, catalog, capture, lint, check, snapshot, compare, grade-compare, preview, play, present, beats,... |
| [`hyperframes-core`](skills/hyperframes-core) | The HyperFrames composition contract, build one renderable project. |
| [`hyperframes-creative`](skills/hyperframes-creative) | Non-animation creative direction for HyperFrames videos. |
| [`hyperframes-keyframes`](skills/hyperframes-keyframes) | Use when a HyperFrames composition needs a punch-in, punch-out, zoom, reframe, Ken Burns treatment, camera move, visual match/whip handoff, or other... |
| [`hyperframes-registry`](skills/hyperframes-registry) | Search, install, and wire registry blocks and components into HyperFrames compositions. |
| [`hyperframes-studio`](skills/hyperframes-studio) | Use when working with a person on a HyperFrames project in Studio: first, whether their message asks for a change at all (questions, loose ideas and... |
| [`media-use`](skills/media-use) | Agent Media OS, the single skill for every media need in a HyperFrames project. |
| [`product-launch-video`](skills/product-launch-video) | Turn a product or marketing URL, pasted script, or brief into a product launch / promo video, SaaS promos, feature reveals, product demos, app and... |

## Writing and marketing

| Skill | What it does |
|---|---|
| [`marketing`](skills/marketing) (plugin) | Plugin: ab-test-setup, ad-creative, ai-seo, analytics-tracking, churn-prevention, cold-email, competitor-alternatives, content-strategy, copy-editing, copywriting, email-sequence, form-cro, free-tool-strategy, launch-strategy, marketing-ideas, marketing-psychology, onboarding-cro, page-cro, paid-ads, paywall-upgrade-cro, popup-cro, pricing-strategy, product-marketing-context, programmatic-seo, referral-program, schema-markup, seo-audit, signup-flow-cro, social-content |
| [`typefully`](skills/typefully) | Create, schedule, and manage social media posts via Typefully. |
| [`write-freek-dev-blogpost`](skills/write-freek-dev-blogpost) | When the user wants to write, draft, or outline a blog post for freek.dev. |
| [`writing-html-copy`](skills/writing-html-copy) | Writes and reviews clear, specific text for HTML pages. |

## Other

| Skill | What it does |
|---|---|
| [`music`](skills/music) (plugin) | Plugin: ableton |
| [`screenshots`](skills/screenshots) | Generate marketing screenshots of your app using Playwright. |
| [`rex`](skills/rex) | Use the rex CLI to manage Rex sessions, open tabs, arrange panes, run commands, inspect terminal output, and control connected Rex apps. |
| [`rust-best-practices`](skills/rust-best-practices) | Guide for writing idiomatic Rust code based on Apollo GraphQL's best practices handbook. |
| [`there-there`](skills/there-there) | Manage There There helpdesk tickets, contacts, and channels using the there-there CLI. |

## Sync to the agents

There is no permanent local copy of this repo. GitHub is the source; `sync.sh` copies the skills and `AGENTS.md` to where each agent looks for them:

| Agent | Skills | Instructions |
|---|---|---|
| Claude Code | `~/.claude/skills` | `~/.claude/CLAUDE.md` |
| Codex | `~/.agents/skills`, `~/.codex/skills` | `~/.codex/AGENTS.md` |

T3 Code runs on Claude Code or Codex and picks up their skills. Add more targets at the top of the script.

Install or update:

```bash
tmp=$(mktemp -d) && git clone -q --depth 1 https://github.com/TijsDeMulWeb/ai-skills "$tmp" \
  && "$tmp/sync.sh" --copy && rm -rf "$tmp"
```

Change a skill: clone the repo, edit, commit, push, then run the command above.

The script only replaces copies and links it made itself (copies carry a `.synced-from-config` file). A real folder with the same name is skipped and reported. An existing `CLAUDE.md` or `AGENTS.md` is moved to a `.backup-` file first. `./sync.sh` without `--copy` links instead of copies, for when you do keep a local clone.

## Not in this repo

These skills are symlinks to `~/config/.agents/skills` and live outside this folder:

`code-review`, `grill-me`, `grill-with-docs`, `implement`, `improve-codebase-architecture`, `research`, `teach`, `wayfinder`, `wizard`, `writing-for-agents`
