#!/usr/bin/env bash
# ATAX Remote one-command installer for macOS and Linux.
# Downloads and sets up the ATAX Remote daemon and pairs this machine with your ATAX server.
set -euo pipefail

ATAX_SERVER_URL="${ATAX_SERVER_URL:-https://atax.todadjp.workers.dev}"
INSTALL_DIR="${HOME}/.atax-remote"

echo "==> Installing ATAX Remote into ${INSTALL_DIR}..."
echo "    Server: ${ATAX_SERVER_URL}"

if [[ -f "${INSTALL_DIR}/local-worker/setup.sh" ]]; then
  echo "==> Existing ATAX Remote installation found; launching setup & pairing..."
  exec bash "${INSTALL_DIR}/local-worker/setup.sh" --no-pull --re-enroll
fi

if ! command -v git >/dev/null 2>&1; then
  echo "Error: git is required to install ATAX Remote." >&2
  exit 1
fi

if ! command -v node >/dev/null 2>&1; then
  echo "Error: Node.js (>= 18) is required. Please install Node.js LTS first." >&2
  exit 1
fi

echo "==> Fetching ATAX Remote runtime..."
mkdir -p "${INSTALL_DIR}"
if [[ -d "${INSTALL_DIR}/.git" ]]; then
  git -C "${INSTALL_DIR}" pull --ff-only || true
else
  git clone --depth 1 https://github.com/dinilmusick/ATAX.git "${INSTALL_DIR}"
fi

chmod +x "${INSTALL_DIR}/local-worker/setup.sh"
exec bash "${INSTALL_DIR}/local-worker/setup.sh" --server "${ATAX_SERVER_URL}"
