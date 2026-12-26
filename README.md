# Rails 8 + Hotwire + ViewComponent Example

Full-stack Ruby on Rails visual regression example using **Rails 8**, **Propshaft**, **Hotwire (`turbo-rails` + `stimulus-rails`)**, **ViewComponent**, and **`snappy-rails`**.

## What It Demonstrates

- Full-page `ActionDispatch::IntegrationTest` snapshots across responsive viewports (`1280x720`, `375x812`) and dark mode (`dark_mode: true`)
- Component-level `ViewComponent::TestCase` snapshots using `render_inline(...)` + `SnappyRails` `layout_wrapper` that injects the exact Propshaft-fingerprinted stylesheet (`stylesheet_link_tag("application")`)
- Serving precompiled Propshaft assets from `local_dist_dir: "public"` so `/assets/application-<digest>.css` resolves with zero 404s

## Run Locally (No API Key Required)

```bash
bundle install
npm install
npx get-snappy install-browsers
npm run snappy:dry-run
```

Inspect `.snappy-dry-run/diagnostics.json` and `.snappy-dry-run/run1/` to review captured screenshots.

## Connect to Get Snappy in CI

This repository includes [`.github/workflows/snappy.yml`](.github/workflows/snappy.yml):

1. Create a project in [Get Snappy](https://get-snappy.com) and copy its API key.
2. Add `GET_SNAPPY_API_KEY` as a GitHub Actions repository secret (**Settings → Secrets and variables → Actions**).
3. Push to `main` to establish your baseline, then open a pull request (for example, edit styles in `app/assets/stylesheets/application.css`) to see Get Snappy report visual diffs directly on the PR.

Without `GET_SNAPPY_API_KEY` configured (such as on fork PRs), the workflow automatically falls back to `npm run snappy:dry-run`.
