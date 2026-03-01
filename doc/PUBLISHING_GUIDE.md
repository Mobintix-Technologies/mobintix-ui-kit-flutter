# Publishing Guide — MOBINTIX UI Kit

This guide walks you through setting up a pub.dev account, publishing your
first version, and using CI/CD to automate future releases.

---

## Table of Contents

1. [Create a pub.dev Account](#1-create-a-pubdev-account)
2. [First-Time Local Publish](#2-first-time-local-publish)
3. [Set Up Trusted Publishing (GitHub Actions)](#3-set-up-trusted-publishing-github-actions)
4. [CI/CD Workflow Overview](#4-cicd-workflow-overview)
5. [Releasing a New Version](#5-releasing-a-new-version)
6. [Manual Version Bump (Without CI)](#6-manual-version-bump-without-ci)
7. [Troubleshooting](#7-troubleshooting)

---

## 1. Create a pub.dev Account

### Step 1: Go to pub.dev

Open [https://pub.dev](https://pub.dev) in your browser.

### Step 2: Sign in with Google

1. Click **Sign in** (top-right corner).
2. Sign in with the **Google account** you want associated with your packages.
3. Accept the pub.dev terms of service.

### Step 3: (Optional) Create a Verified Publisher

A verified publisher gives your packages a badge and groups them under an
organization name (e.g., `mobintix.com`).

1. Go to [https://pub.dev/create-publisher](https://pub.dev/create-publisher).
2. Enter your publisher domain (e.g., `mobintix.com`).
3. pub.dev will ask you to verify domain ownership via a DNS TXT record:
   - Add a TXT record to your domain's DNS with the value pub.dev provides.
   - Wait for DNS propagation (usually 5–30 minutes).
4. Click **Verify**.
5. Once verified, you can transfer packages to this publisher.

> **Note:** A verified publisher is optional but recommended for professional
> packages. You can publish without one using your personal Google account.

### Step 4: Authenticate Locally

Open a terminal and run:

```bash
dart pub login
```

This opens a browser window. Sign in with the same Google account. Once
authenticated, your machine is linked to your pub.dev account.

To verify:

```bash
dart pub token list
```

---

## 2. First-Time Local Publish

The first publish **must** be done locally (not via CI). This establishes
package ownership on pub.dev.

### Pre-publish Checklist

```bash
# 1. Make sure you're in the package root
cd /path/to/mobintix_ui_kit

# 2. Verify everything is clean
flutter pub get
flutter analyze --fatal-infos
flutter test
dart format --set-exit-if-changed lib/ test/

# 3. Dry-run to catch issues
dart pub publish --dry-run
```

Fix any errors the dry-run reports before proceeding.

### Publish

```bash
dart pub publish
```

You'll see a summary of what will be uploaded. Type `y` to confirm.

After publishing:
- Your package is live at `https://pub.dev/packages/<your_package_name>`
- It takes a few minutes for the pub.dev score to calculate
- The "Example" tab will show your `example/lib/main.dart`

### (Optional) Transfer to Verified Publisher

If you created a verified publisher:

1. Go to your package page on pub.dev.
2. Click **Admin** tab.
3. Under "Publisher", click **Transfer to publisher**.
4. Select your verified publisher.
5. Confirm.

---

## 3. Set Up Trusted Publishing (GitHub Actions)

Trusted publishing lets GitHub Actions publish to pub.dev **without any
secrets or tokens**. It uses OpenID Connect (OIDC).

### Step 1: Go to Package Admin

1. Open your package on pub.dev: `https://pub.dev/packages/<your_package_name>`
2. Click the **Admin** tab.

### Step 2: Enable Automated Publishing

1. Scroll to **Automated publishing**.
2. Click **Enable publishing from GitHub Actions**.
3. Fill in the form:

| Field | Value |
|---|---|
| **Repository** | `mobintix-tech/ui_kit` (your GitHub org/repo) |
| **Tag pattern** | `v*` |
| **Require environment** | Leave empty |

4. Click **Save**.

### Step 3: Verify Repository Settings

Make sure your GitHub repository:
- Is **public** (or you have a GitHub Pro/Enterprise plan for private repos).
- Has GitHub Actions enabled (Settings → Actions → General → Allow all actions).

### Step 4: Test It

Push a tag to trigger the publish workflow:

```bash
git tag v0.0.1
git push origin v0.0.1
```

Go to GitHub → Actions tab → you should see the **Publish to pub.dev**
workflow running. It will authenticate via OIDC and publish automatically.

---

## 4. CI/CD Workflow Overview

Three workflows live in `.github/workflows/`:

### `ci.yml` — Continuous Integration

```
Triggers: Push to main/develop, PRs to main
```

| Step | Command |
|---|---|
| Install deps | `flutter pub get` |
| Check format | `dart format --set-exit-if-changed lib/ test/` |
| Analyze | `flutter analyze --fatal-infos` |
| Test | `flutter test --coverage` |
| Example check | `flutter analyze` in `example/` |
| Dry-run | `dart pub publish --dry-run` |

**This runs on every PR.** If any step fails, the PR is blocked.

### `release.yml` — Version Bump & Tag (Manual Trigger)

```
Triggers: Manual dispatch from GitHub Actions UI
```

What it does:
1. Reads current version from `pubspec.yaml`
2. Bumps it based on your selection (patch/minor/major)
3. Updates `pubspec.yaml` with new version
4. Adds entry to `CHANGELOG.md`
5. Commits: `chore: release vX.Y.Z`
6. Creates git tag `vX.Y.Z`
7. Pushes commit + tag
8. Creates a GitHub Release with auto-generated notes

### `publish.yml` — Publish to pub.dev

```
Triggers: When a v* tag is pushed (auto-triggered by release.yml)
```

What it does:
1. Runs full CI checks (format, analyze, test)
2. Publishes to pub.dev using `dart pub publish --force`
3. Authenticates via OIDC (no secrets needed)

### Flow Diagram

```
  You trigger "Release" workflow
         │
         ▼
  ┌─────────────────┐
  │  release.yml     │
  │  Bump version    │
  │  Update CHANGELOG│
  │  Commit & Tag    │
  │  Push v0.0.2     │
  └────────┬─────────┘
           │ tag push triggers
           ▼
  ┌─────────────────┐
  │  publish.yml     │
  │  Analyze & Test  │
  │  Publish to      │
  │  pub.dev         │
  └─────────────────┘
```

---

## 5. Releasing a New Version

### Using GitHub Actions (Recommended)

1. Go to your repository on GitHub.
2. Click **Actions** tab.
3. In the left sidebar, click **Release & Version Bump**.
4. Click **Run workflow** (top-right).
5. Select the bump type:

| Type | When to Use | Example |
|---|---|---|
| **patch** | Bug fixes, small tweaks | 0.0.1 → 0.0.2 |
| **minor** | New features, non-breaking | 0.0.2 → 0.1.0 |
| **major** | Breaking API changes | 0.1.0 → 1.0.0 |

6. (Optional) Enter a pre-release label like `beta` or `rc.1`
   - Result: `0.1.0-beta` or `1.0.0-rc.1`
7. Click **Run workflow**.
8. Wait for both workflows to complete:
   - **Release & Version Bump** → commits and tags
   - **Publish to pub.dev** → publishes the package

9. Verify on pub.dev: `https://pub.dev/packages/<your_package_name>`

### After Release

- Update the `CHANGELOG.md` with detailed notes for what changed
  (the auto-generated entry is a placeholder).
- The GitHub Release page will have auto-generated notes from commits.

---

## 6. Manual Version Bump (Without CI)

If you prefer to release manually:

```bash
# 1. Update version in pubspec.yaml
#    Change: version: 0.0.1  →  version: 0.0.2

# 2. Update CHANGELOG.md with release notes

# 3. Commit
git add pubspec.yaml CHANGELOG.md
git commit -m "chore: release v0.0.2"

# 4. Tag
git tag v0.0.2

# 5. Push
git push origin main --tags
```

If trusted publishing is set up, pushing the tag triggers automatic
publishing. Otherwise, publish manually:

```bash
dart pub publish
```

---

## 7. Troubleshooting

### "Package validation found the following error"

Run `dart pub publish --dry-run` and fix all listed errors before publishing.

Common issues:
- Missing `LICENSE` file
- Missing `homepage` or `repository` in pubspec.yaml
- Description too long (max 180 chars on one line)
- Package name already taken on pub.dev

### "Authentication failed" in CI

- Verify trusted publishing is configured on pub.dev (Admin → Automated publishing).
- Check the repository name matches exactly (org/repo).
- Ensure the tag pattern matches (should be `v*`).
- The `publish.yml` must have `permissions: id-token: write`.

### "Package name already taken"

If a package name is taken on pub.dev, rename your package before publishing:

1. Change `name:` in `pubspec.yaml`
2. Update all `import 'package:old_name/...'` to the new name
3. Update `example/pubspec.yaml` dependency name

### "Pub score is low"

Check these common point losses:
- No `example/` directory → add one (already done)
- No API documentation → add `///` doc comments to public APIs
- Outdated dependencies → run `flutter pub upgrade`
- Platform support not declared → add `platforms:` to pubspec.yaml

### "Pre-commit hook failed"

Run these before committing:

```bash
dart format lib/ test/ example/
flutter analyze
flutter test
```

---

## Quick Reference

| Task | Command / Action |
|---|---|
| Login to pub.dev | `dart pub login` |
| Check before publish | `dart pub publish --dry-run` |
| First publish | `dart pub publish` |
| Release new version | GitHub Actions → Release & Version Bump |
| Check pub score | `https://pub.dev/packages/<name>/score` |
| View package | `https://pub.dev/packages/<name>` |
