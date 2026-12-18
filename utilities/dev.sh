#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")/.."
export BUNDLE_PATH="$HOME/.local/share/tdspw/bundle"
export BUNDLE_VERSION=system
export BUNDLE_FROZEN=true
export MAKEFLAGS=-j4
case "${1:-serve}" in
  install) exec bundle install ;;
  build) exec bundle exec jekyll build ;;
  serve) exec bundle exec jekyll serve --host 127.0.0.1 --force_polling ;;
  *) echo "Usage: bash utilities/dev.sh [install|build|serve]" >&2; exit 2 ;;
esac
