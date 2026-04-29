#!/bin/bash
cd /c/Users/siddh/Downloads/Earthana/Earthana

echo "Creating fresh git history without secrets..."

# Remove the old .git folder and reinitialize
rm -rf .git

# Init fresh repo
git init
git checkout -b main

# Set identity
git config user.email "siddharthdeva12@gmail.com"
git config user.name "devasiddharth"

# Stage everything (app.yaml already has secrets removed)
git add .

# Single clean commit
git commit -m "Initial Earthana ERP release"

# Push to GitHub
git remote add origin https://github.com/devasiddharth/Earthana.git
git push -u origin main --force

echo "Done! Exit: $?"
