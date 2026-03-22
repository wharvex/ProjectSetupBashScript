#!/usr/bin/env bash

# -----------------------------------------------------------------------------
# setup_project.sh — Initialize a new GitHub project from scratch
#
# Usage: ./setup_project.sh <project-name>
#
# What this script does:
#   1. Creates a local directory and git repo for the project
#   2. Adds an initial README
#   3. Creates a public GitHub repo via the `gh` CLI
#   4. Pushes the first commit to GitHub
# -----------------------------------------------------------------------------

# --- Strict mode ---
# -e  exit immediately if any command fails
# -u  treat unset variables as errors (catches typos like $PROEJCT_NAME)
# -o pipefail  if any command in a pipeline fails, the whole pipeline fails
#              (without this, only the last command's exit code is checked)
set -euo pipefail

# --- Helper: print an error message to stderr and exit ---
# Writing errors to stderr (>&2) keeps them separate from normal output,
# which matters when the script's stdout is piped or redirected.
die() {
    echo "Error: $*" >&2
    exit 1
}

# --- Validate arguments ---
# $# holds the number of arguments passed to the script.
# We require exactly one: the project name.
if [[ $# -ne 1 ]]; then
    echo "Usage: $(basename "$0") <project-name>" >&2
    echo "  Example: $(basename "$0") MyAwesomeApp" >&2
    exit 1
fi

# Assign the first argument to a named variable for clarity.
PROJECT_NAME="$1"

# --- Validate the project name ---
# A GitHub repo name must contain only letters, numbers, hyphens, and underscores.
# The [[ ]] conditional with =~ performs a regex match (bash built-in, no subprocess).
if [[ ! "$PROJECT_NAME" =~ ^[a-zA-Z0-9_-]+$ ]]; then
    die "Project name '$PROJECT_NAME' is invalid. Use only letters, numbers, hyphens, and underscores."
fi

# Guard against accidentally running this inside an existing directory by that name.
if [[ -d "$PROJECT_NAME" ]]; then
    die "Directory '$PROJECT_NAME' already exists. Choose a different name or remove it first."
fi

# --- Verify required tools are installed ---
# 'command -v' returns 0 (success) if the program is found on PATH, non-zero otherwise.
# We check upfront so the user gets a clear message instead of a cryptic failure mid-script.
for cmd in git gh; do
    command -v "$cmd" &>/dev/null || die "'$cmd' is not installed or not on PATH."
done

# --- Begin setup ---
echo "Setting up project: $PROJECT_NAME"

# Create and enter the project directory.
# Using 'cd' inside a script only affects the current shell process — it won't
# change your terminal's working directory after the script exits. That's fine here.
mkdir "$PROJECT_NAME"
cd "$PROJECT_NAME"

# Initialize a new git repository in the current directory.
git init

# Create the README, using the project name as the heading.
# Double-quoting variables prevents word-splitting and glob expansion on their values.
echo "# $PROJECT_NAME" > README.md

# Stage all files and make the first commit.
git add .
git commit -m "first commit"

# Create a public GitHub repository linked to this local repo.
# --public    makes the repo publicly visible
# --source=.  tells gh to use the current directory as the local source
gh repo create "$PROJECT_NAME" --public --source=.

# Push the initial commit and set the remote tracking branch (-u = --set-upstream).
# After this, plain `git push` and `git pull` will work without extra arguments.
git push -u origin main

echo "Done! Project '$PROJECT_NAME' is live on GitHub."
