#!/bin/bash

curl -fsS -X POST \
  "https://api.github.com/repos/alvesmagnocavalcante/git-actions-aulas/actions/workflows/primeiro-workflow.yml/dispatches" \
  -H "Authorization: Bearer ${GITHUB_TOKEN}" \
  -H "Content-Type: application/json" \
  -d '{"ref":"main"}'