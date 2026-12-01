#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

BASE_DIR="${HOME}/mu-cloud"
REPO_DIR="${BASE_DIR}/production"

pkg update -y
pkg install -y git ffmpeg jq openssh

mkdir -p "${BASE_DIR}/renders" "${BASE_DIR}/staging" "${BASE_DIR}/public-releases"

if [ -d "${REPO_DIR}/.git" ]; then
  git -C "${REPO_DIR}" fetch --all --prune
else
  git clone https://github.com/Vanellye/the-land-of-mu.git "${REPO_DIR}"
fi

printf '\nMŬ Termux workstation ready.\n'
printf 'Repository: %s\n' "${REPO_DIR}"
printf 'Renders:    %s\n' "${BASE_DIR}/renders"
printf 'Staging:    %s\n' "${BASE_DIR}/staging"
printf 'Releases:   %s\n' "${BASE_DIR}/public-releases"
printf '\nNo cloud credentials were requested or stored.\n'
printf 'Review git status and the release manifest before any upload or publication.\n'
