#!/usr/bin/env bash
# Prepare a tangent's state directory and record a baseline of the working
# directory, so /tangent:conclude can later tell which file changes the
# tangent made.
#
# In git, the baseline file holds a "<blob hash>\t<path>" line for every file
# that is already modified, deleted, or untracked at the start, so changes the
# tangent makes to those files can be told apart from the ones already there.
#
# Usage: start.sh <state-dir>
set -u

state_dir="$1"
mkdir -p "$state_dir"
index="$state_dir/index.md"

echo "index: $index"
echo "cwd: $PWD"
echo "time: $(date -u +%Y-%m-%dT%H:%M:%SZ)"

if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  baseline="$state_dir/baseline-$(date -u +%Y%m%dT%H%M%SZ)-$$.tsv"
  (
    cd "$(git rev-parse --show-toplevel)" || exit 1
    git status --porcelain=v1 -z --untracked-files=all |
      while IFS= read -r -d '' entry; do
        code="${entry:0:2}"
        path="${entry:3}"
        # Renames and copies are followed by their original path; skip it.
        case "$code" in R*|C*) IFS= read -r -d '' _ ;; esac
        if [ -e "$path" ]; then
          printf '%s\t%s\n' "$(git hash-object -- "$path")" "$path"
        else
          printf 'deleted\t%s\n' "$path"
        fi
      done
  ) >"$baseline"
  count=$(wc -l <"$baseline")

  echo "vcs: git"
  echo "head: $(git rev-parse --verify -q HEAD || echo none)"
  branch=$(git branch --show-current)
  echo "branch: ${branch:-none}"
  echo "baseline: $baseline"
  echo "files already modified or untracked at start: $count"
else
  echo "vcs: none"
  echo "baseline: none"
fi

echo "current index:"
if [ -f "$index" ]; then
  sed 's/^/  /' "$index"
else
  echo "  (none yet)"
fi
