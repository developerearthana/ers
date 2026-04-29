#!/bin/bash
set -e
cd /c/Users/siddh/Downloads/Earthana/Earthana

echo "Step 1: Removing secrets from all commits..."
FILTER_BRANCH_SQUELCH_WARNING=1 git filter-branch -f --tree-filter '
  if [ -f app.yaml ]; then
    sed -i "s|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|REDACTED|g" app.yaml
    sed -i "s|CaOgymWHTJdP2OVy|REDACTED|g" app.yaml
    sed -i "s|lY3tdlHG7C94H9S18qX1pG33AqJRWXwzVcMewKc0BbSA|REDACTED|g" app.yaml
    sed -i "s|16399710731-gplvq6raic9ev82ughj8fs0koeu2bpqc.apps.googleusercontent.com|REDACTED|g" app.yaml
  fi
' --all

echo "Step 2: Setting new remote..."
git remote set-url origin https://github.com/devasiddharth/Earthana.git

echo "Step 3: Pushing to GitHub..."
git push -u origin main --force

echo "DONE! Exit code: $?"
