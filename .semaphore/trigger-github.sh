#!/usr/bin/env bash
set -euo pipefail

# O token vem de um Secret do Semaphore com permissão Actions: write.
: "${GITHUB_ACTIONS_TOKEN:?Crie o Secret github-actions-token no Semaphore}"

# workflow_dispatch inicia o workflow na branch main.
curl --fail-with-body --silent --show-error \
  --request POST \
  --header 'Accept: application/vnd.github+json' \
  --header "Authorization: Bearer ${GITHUB_ACTIONS_TOKEN}" \
  --header 'X-GitHub-Api-Version: 2022-11-28' \
  --data '{"ref":"main"}' \
  'https://api.github.com/repos/alvesmagnocavalcante/git-actions-aulas/actions/workflows/primeiro-workflow.yml/dispatches'

echo 'Workflow solicitado ao GitHub Actions.'
