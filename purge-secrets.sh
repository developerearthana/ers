#!/bin/bash
cd /c/Users/siddh/Downloads/Earthana/Earthana

echo "Purging secrets from git history..."

FILTER_BRANCH_SQUELCH_WARNING=1 git filter-branch -f --tree-filter '
  if [ -f app.yaml ]; then
    sed -i "s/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/REDACTED_SECRET/g" app.yaml
    sed -i "s/CaOgymWHTJdP2OVy/REDACTED_PASS/g" app.yaml
    sed -i "s/lY3tdlHG7C94H9S18qX1pG33AqJRWXwzVcMewKc0BbSA/REDACTED_AUTH/g" app.yaml
  fi
' --all

echo "Purge done. Pushing..."
git push origin main --force
echo "Push result: $?"
