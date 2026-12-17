# AGENTS.md: Photo Cleaner (Android)

Briefing for an AI assistant opening this repo (written 2026-12-17). If code and this file disagree, the code wins; fix this file in the same change.

## Start here
- **What it is:** an Android app for going through a Google Photos library one photo at a time, month by month, keeping or deleting each one (deletions go to the Google Photos trash). No backend, no account, no analytics. Counterpart of `Nissaar/photo-sweep`.
- **Stack / layout:** Gradle Android project (`app/`, `gradle/`), `site/` (small public site: landing and privacy pages, `deploy.sh`), `docs/`, `tools/`.
- This repo is one of the owner's homelab projects (GitHub `Nissaar/<name>`). The whole homelab is documented in the private repo `Nissaar/self-hosted` (`AGENTS.md` root map, `docs/ARCHITECTURE.md`, `docs/OPERATIONS.md`); you do not need it to work here.
- **Checks before a PR (CI runs the same):** `./gradlew testDebugUnitTest lintDebug assembleDebug assembleRelease` (workflow `CI`; `Release` builds the release).
- Every release needs short plain notes on the GitHub release and in the app's "What's new", like Photo Sweep.

## Rules (always)
- **No private details in this public repo or its PRs**: no server IPs or hostnames, SSH details, env-file paths, tokens, DSNs, recovery codes, tailnet names. Use placeholders. Real values live outside git.
- Stage files by name (`git status --short` first, never `git add -A`); no signature or attribution lines in commits, PRs or release notes; keep commit titles plain.
- Everything must stay free: no new paid service, no new hosted dependency without the owner's say.
- Floating image tags are the owner's decision (no pinning).
- Docs change in the same PR as the code: this file and `README.md` must stay true.
- `Mirror to GitLab` may show red: GitLab refuses the force-push to its protected branch. It says nothing about your change; do not "fix" it in code.
