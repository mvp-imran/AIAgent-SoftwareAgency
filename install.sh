#!/bin/bash

# Software Agency — One-click installer
# Author: Imran (https://github.com/mvp-imran)
# Repo: https://github.com/mvp-imran/CloudFinOpsbyAI

set -e

REPO="https://github.com/mvp-imran/CloudFinOpsbyAI.git"
DIR="$HOME/software-agency"

echo ""
echo "🎭 Software Agency — Setup by Imran"
echo "──────────────────────────────────────"

# Clone repo
if [ -d "$DIR" ]; then
  echo "📁 Directory already exists. Pulling latest..."
  cd "$DIR" && git pull
else
  echo "📦 Cloning repository..."
  git clone "$REPO" "$DIR"
  cd "$DIR"
fi

# Create CLAUDE.md for Claude Code auto-detection
echo "🤖 Setting up CLAUDE.md for Claude Code..."
cp SKILL.md CLAUDE.md

echo ""
echo "✅ Done! Software Agency is ready."
echo ""
echo "──────────────────────────────────────"
echo "Next steps:"
echo ""
echo "1️⃣  Claude.ai Project Setup:"
echo "   → https://claude.ai/projects"
echo "   → Create a new project named 'Software Agency'"
echo "   → Add SKILL.md as project knowledge"
echo ""
echo "2️⃣  VS Code:"
echo "   → Install Claude Code extension"
echo "   → Open this folder: $DIR"
echo "   → CLAUDE.md is auto-detected by Claude Code"
echo ""
echo "3️⃣  Test it:"
echo "   → Type: Activate the Frontend Developer"
echo "   → Or:   Scan my code for vulnerabilities"
echo ""
echo "📂 Installed to: $DIR"
echo "🔗 GitHub: https://github.com/mvp-imran/CloudFinOpsbyAI"
echo "──────────────────────────────────────"

# Open in VS Code if available
if command -v code &> /dev/null; then
  echo ""
  echo "🟦 Opening in VS Code..."
  code "$DIR"
fi
