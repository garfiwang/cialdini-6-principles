#!/bin/bash
set -e

REPO_NAME="cialdini-6-principles"
OWNER="garfiwang"

echo "Initializing git repository..."
git init
git checkout -b main || git checkout main

echo "Staging files..."
git add .

echo "Committing..."
git commit -m "feat: publish Cialdini 6 Principles article to GitHub Pages"

echo "Creating GitHub repository..."
gh repo create "$REPO_NAME" --public --source=. --push || (git remote add origin "https://github.com/$OWNER/$REPO_NAME.git" && git push -u origin main)

echo "Enabling GitHub Pages on main branch..."
sleep 3
echo '{"source": {"branch": "main", "path": "/"}}' | gh api -X POST /repos/$OWNER/$REPO_NAME/pages --input - || true

echo "GitHub Pages configured! The site should be live at: https://$OWNER.github.io/$REPO_NAME/"
