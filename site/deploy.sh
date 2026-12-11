#!/usr/bin/env bash
# Deploy this folder to Cloudflare Pages (project photo-cleaner -> photocleaner.mgopee.me).
# Needs CLOUDFLARE_API_TOKEN (Pages: Edit) and CLOUDFLARE_ACCOUNT_ID in the environment.
set -euo pipefail
cd "$(dirname "$0")"
npx --yes wrangler@3 pages deploy . --project-name photo-cleaner --branch main --commit-dirty=true
