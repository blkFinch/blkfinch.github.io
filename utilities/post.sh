#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")/.."

if [ $# -eq 0 ]; then
  echo "Usage: bash utilities/post.sh <post title>" >&2
  exit 2
fi

title="$*"
slug=$(printf '%s' "$title" | tr '[:upper:]' '[:lower:]' | sed -e 's/[^a-z0-9]\{1,\}/-/g' -e 's/^-//' -e 's/-$//')
if [ -z "$slug" ]; then
  echo "Cannot make a filename from title: $title" >&2
  exit 1
fi

if ls _posts/*-"$slug".md >/dev/null 2>&1; then
  echo "A post with slug '$slug' already exists:" >&2
  ls _posts/*-"$slug".md >&2
  exit 1
fi

file="_posts/$(date +%Y-%m-%d)-$slug.md"
escaped=$(printf '%s' "$title" | sed -e 's/\\/\\\\/g' -e 's/"/\\"/g')
printf -- '---\ntitle: "%s"\ntags: []\n---\n\n' "$escaped" > "$file"
echo "$file"
