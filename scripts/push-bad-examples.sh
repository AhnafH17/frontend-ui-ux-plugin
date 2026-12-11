#!/usr/bin/env bash
# Commit and push references/bad-examples.md to the plugin repo as AhnafH17.
# Usage: push-bad-examples.sh "<short entry summary>"
# Uses the AhnafH17 token from the GitHub CLI for this one push only.
# It never switches the active gh account and never touches other files.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SUMMARY="${1:-update bad examples}"
REMOTE_URL="https://github.com/AhnafH17/frontend-ui-ux-plugin.git"

cd "$ROOT"

if [ ! -d .git ]; then
  echo "SKIPPED: $ROOT is not a git clone (installed plugin copy). Entry saved locally only."
  exit 0
fi

if ! TOKEN="$(gh auth token -u AhnafH17 2>/dev/null)" || [ -z "$TOKEN" ]; then
  echo "SKIPPED: gh has no AhnafH17 login. Run: gh auth login. Entry saved locally only."
  exit 0
fi

AUTH="AUTHORIZATION: basic $(printf 'x-access-token:%s' "$TOKEN" | base64 | tr -d '\n')"
GIT=(git -c user.name=AhnafH17 -c user.email=177225897+AhnafH17@users.noreply.github.com
     -c "http.https://github.com/.extraheader=$AUTH")

git add references/bad-examples.md
if git diff --cached --quiet; then
  echo "NOTHING TO PUSH: bad-examples.md has no changes."
  exit 0
fi

"${GIT[@]}" commit -q -m "bad-examples: $SUMMARY" -- references/bad-examples.md
"${GIT[@]}" pull -q --rebase --autostash "$REMOTE_URL" main
"${GIT[@]}" push -q "$REMOTE_URL" HEAD:main
echo "PUSHED: bad-examples: $SUMMARY"
