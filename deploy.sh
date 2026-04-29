#!/bin/bash
# Earthana ERP - Push Updates to GitHub & Auto-Deploy to Vercel
# Usage: Just run this script whenever you want to publish changes

cd /c/Users/siddh/Downloads/Earthana/Earthana

echo "📦 Preparing update..."

# Stage all changes
git add .

# Ask for a commit message (or use a default)
echo ""
read -p "📝 Describe your changes (press Enter to skip): " msg
if [ -z "$msg" ]; then
  msg="Update: $(date '+%Y-%m-%d %H:%M')"
fi

# Commit
git commit -m "$msg"

# Push to GitHub (Vercel will auto-deploy from here)
echo ""
echo "🚀 Pushing to GitHub..."
git push origin main

echo ""
echo "✅ Done! Vercel will auto-deploy in ~1 minute."
echo "🌐 Check your deployment at: https://vercel.com/dashboard"
