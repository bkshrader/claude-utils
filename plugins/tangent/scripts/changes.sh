#!/usr/bin/env bash
# Report file changes made in a directory since a /tangent:start baseline.
#
# In git, each candidate file's content now is compared with its content at the
# start: the hash from the baseline file if it was already modified then, or
# its blob in the start commit otherwise. Files that were already modified at
# the start and have not changed since are counted, not listed.
#
# Usage: changes.sh <dir> <start-time> [<start-head> [<baseline-file>]]
#   <start-time>     ISO 8601 UTC time from the baseline, used when not in git
#   <start-head>     commit from the baseline, or "none" for a repo with no commits
#   <baseline-file>  baseline written by start.sh, or "none"
set -u

# Without associative arrays, bash evaluates a path used as a subscript as
# arithmetic, which can run commands embedded in a file name.
if ((BASH_VERSINFO[0] < 4)); then
  echo "changes.sh requires bash 4 or later" >&2
  exit 1
fi

dir="$1"
since="$2"
head="${3:-none}"
baseline="${4:-none}"

if ! git -C "$dir" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "vcs: none"
  echo "files modified since $since:"
  find "$dir" -type f -newermt "$since" \
    -not -path '*/.git/*' -not -path '*/node_modules/*' -not -path '*/.venv/*' \
    | sed 's/^/  /'
  exit 0
fi

cd "$(git -C "$dir" rev-parse --show-toplevel)" || exit 1

declare -A start_hash || exit 1
if [ "$baseline" != none ] && [ -f "$baseline" ]; then
  while IFS=$'\t' read -r hash path; do
    start_hash["$path"]=$hash
  done <"$baseline"
fi

# Candidates: files dirty at the start, files dirty now, and files touched by
# commits made since the start.
declare -A candidates || exit 1
for path in "${!start_hash[@]}"; do candidates["$path"]=1; done
while IFS= read -r -d '' entry; do
  code="${entry:0:2}"
  candidates["${entry:3}"]=1
  case "$code" in R*|C*) IFS= read -r -d '' _ ;; esac
done < <(git status --porcelain=v1 -z --untracked-files=all)
if [ "$head" != none ]; then
  while IFS= read -r -d '' path; do
    candidates["$path"]=1
  done < <(git diff -z --name-only "$head" HEAD)
fi

echo "vcs: git"
echo "repo root: $PWD"
echo "branch now: $(git branch --show-current)"
if [ "$head" != none ]; then
  echo "commits since start:"
  git log --oneline "$head..HEAD" | sed 's/^/  /'
fi

echo "changed during the tangent:"
for path in "${!candidates[@]}"; do
  if [ -n "${start_hash[$path]+set}" ]; then
    before=${start_hash[$path]}
    pre_existing=1
  elif [ "$head" != none ] && git cat-file -e "$head:$path" 2>/dev/null; then
    before=$(git rev-parse "$head:$path")
    pre_existing=0
  else
    before=absent
    pre_existing=0
  fi

  if [ -e "$path" ]; then now=$(git hash-object -- "$path"); else now=deleted; fi

  if [ "$before" = "$now" ] || { [ "$before" = absent ] && [ "$now" = deleted ]; }; then
    continue
  fi

  if [ "$before" = absent ] || [ "$before" = deleted ]; then
    kind=added
  elif [ "$now" = deleted ]; then
    kind=deleted
  else
    kind=modified
  fi
  [ "$pre_existing" = 1 ] && note=" (already modified before the start)" || note=""
  printf '  %s: %s%s\n' "$kind" "$path" "$note"
done | sort -k2

echo "files already modified before the start and untouched since: $(
  n=0
  for path in "${!start_hash[@]}"; do
    if [ -e "$path" ]; then now=$(git hash-object -- "$path"); else now=deleted; fi
    [ "$now" = "${start_hash[$path]}" ] && n=$((n + 1))
  done
  echo "$n"
)"
