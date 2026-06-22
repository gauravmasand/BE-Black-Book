#!/usr/bin/env bash
###############################################################################
#  One-shot script to initialise this BlackBook folder as a Git repo and push
#  it to https://github.com/gauravmasand/BE-Black-Book.
#
#  Prerequisites
#    1. The repository "BE-Black-Book" must already exist on GitHub
#       (create it empty at https://github.com/new if you haven't yet).
#    2. You must be authenticated to GitHub on this machine. Easiest options:
#         a) GitHub CLI:         gh auth login
#         b) Personal Access Token: when prompted, paste a PAT instead of your password
#         c) SSH key already configured (in that case set USE_SSH=1 below)
#
#  Usage:
#    cd "/Users/gauravmasand/Desktop/Project/BlackBook"
#    chmod +x git_setup_and_push.sh
#    ./git_setup_and_push.sh
###############################################################################

set -euo pipefail

# ----- Config ---------------------------------------------------------------
GITHUB_USER="gauravmasand"
REPO_NAME="BE-Black-Book"
USE_SSH=0                       # set to 1 if you have SSH keys set up with GitHub

if [[ "$USE_SSH" == "1" ]]; then
    REMOTE_URL="git@github.com:${GITHUB_USER}/${REPO_NAME}.git"
else
    REMOTE_URL="https://github.com/${GITHUB_USER}/${REPO_NAME}.git"
fi

GIT_USER_NAME="Gaurav Masand"
GIT_USER_EMAIL="masandgaurav231@gmail.com"

# ----- Sanity checks --------------------------------------------------------
command -v git >/dev/null 2>&1 || { echo "ERROR: git is not installed."; exit 1; }
[[ -f BE_Project_BlackBook_Final.tex ]] || {
    echo "ERROR: run this script from inside the BlackBook folder."
    exit 1
}

# ----- Clean any stale build artefacts --------------------------------------
echo "==> Cleaning LaTeX build artefacts..."
rm -f BE_Project_BlackBook_Final.aux \
      BE_Project_BlackBook_Final.log \
      BE_Project_BlackBook_Final.toc \
      BE_Project_BlackBook_Final.lof \
      BE_Project_BlackBook_Final.lot \
      BE_Project_BlackBook_Final.out \
      BE_Project_BlackBook_Final.fdb_latexmk \
      BE_Project_BlackBook_Final.fls \
      BE_Project_BlackBook_Final.synctex.gz

# ----- Init / re-init repo --------------------------------------------------
if [[ -d .git ]]; then
    echo "==> .git already exists — skipping git init."
else
    echo "==> Initialising new git repository (branch: main)..."
    git init -b main
fi

git config user.name  "$GIT_USER_NAME"
git config user.email "$GIT_USER_EMAIL"

# ----- Stage and commit -----------------------------------------------------
echo "==> Staging files..."
git add -A

if git diff --cached --quiet; then
    echo "==> No changes to commit (working tree already up to date)."
else
    echo "==> Creating commit..."
    git commit -m "Initial commit: BE Final-Year Project BlackBook

- Full LaTeX source (BE_Project_BlackBook_Final.tex), 78-page A4 document
- Compiled PDF output (BE_Project_BlackBook_Final.pdf)
- 12 figures (architecture, training curve, parity plot, dataset stats,
  sample molecules, etc.)
- Institute logos and original SPPU/DIT institutional template
- README and .gitignore

Project : Molecular Property Prediction with Graph Neural Networks
Authors : Atharv Patil, Gaurav Masand, Sayali Chavan, Yash Shinkar
Guide   : Prof. Dr. Vanita Kshirsagar
Dept.   : AI & DS, DIT Pimpri | SPPU | A.Y. 2025-2026"
fi

# ----- Configure remote -----------------------------------------------------
if git remote get-url origin >/dev/null 2>&1; then
    echo "==> Updating existing 'origin' to $REMOTE_URL"
    git remote set-url origin "$REMOTE_URL"
else
    echo "==> Adding 'origin' = $REMOTE_URL"
    git remote add origin "$REMOTE_URL"
fi

# ----- Push -----------------------------------------------------------------
echo "==> Pushing to $REMOTE_URL (branch main)..."
echo "    If prompted for credentials and you don't have them set up yet, run:"
echo "      gh auth login           # easiest, uses GitHub CLI"
echo "    or generate a Personal Access Token at https://github.com/settings/tokens"
echo
git push -u origin main

echo
echo "==> DONE. Visit: https://github.com/${GITHUB_USER}/${REPO_NAME}"
