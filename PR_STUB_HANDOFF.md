# PR Stub: Remove `dinilmusick/ATAX.git` Dependency from Public Installer & Sync Menu Bar v1.2.1+

Status: **Stub PR opened to decouple fresh installs from `dinilmusick/ATAX` (PR #1981).**

## Context & Gaps Identified

1. **`cli/install-atax-remote.sh` Clones `dinilmusick/ATAX.git`**
   - Line 30 currently executes `git clone --depth 1 https://github.com/dinilmusick/ATAX.git "${INSTALL_DIR}"` and runs `${INSTALL_DIR}/local-worker/setup.sh`.
   - Once `dinilmusick/ATAX` PR #1981 merges, `local-worker/setup.sh` will be deleted from `dinilmusick/ATAX` `main`, breaking fresh installs.
   - Replace with archive/release installation sourced from `dinilsdesktopapps/apps` (macOS/Linux release portal) once `atax-remote-macos` and `atax-remote-linux` PRs #1 publish artifacts.

2. **Outdated `macos/AtaxWorkerMenuBar.swift` & Legacy Workflow**
   - Update `macos/AtaxWorkerMenuBar.swift` / `install-macos-menubar.sh` from `dinilmusick/ATAX@758be550` (or redirect public releases to `dinilsdesktopapps/apps`), and clean up legacy `android-worker` build steps in `.github/workflows/build-and-release.yml` (Android builds now live in `dinilsmobileapps/atax-remote-android`).

## Tasks for Follow-up Agent

- [ ] Update `cli/install-atax-remote.sh` to install desktop worker artifacts from `dinilsdesktopapps/apps` / `dinilsdesktopapps/atax-remote-*` without cloning `dinilmusick/ATAX.git`.
- [ ] Sync macOS menu bar source (v`1.2.1`+) or deprecate duplicate release steps in favor of `dinilsdesktopapps/apps` manifests (`macos-latest.json`, `linux-latest.json`).
- [ ] Trigger/publish updated `install-atax-remote.sh` release asset (`v1.2.5`+) so `/api/remote/downloads` fallback links remain functional.
- [ ] Remove this stub handoff file once implementation commits are ready.
