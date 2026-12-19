#!/usr/bin/env bash
set -u
found=0

scan() {
  pattern=$1
  shift
  git ls-files -- "$@" | grep -vE 'GeneratedPluginRegistrant|\.lock$' | xargs -r grep -nE "$pattern" /dev/null
}

run() {
  out=$(scan "$@")
  if [ -n "$out" ]; then
    echo "$out"
    found=1
  fi
}

run '(^|[^:])//|/\*' '*.dart' '*.rs' '*.kt' '*.kts' '*.java'
run '<!--' '*.xml'
run '^[[:space:]]*#([^!]|$)' '*.yaml' '*.yml' '*.toml' '*.sh' '*.properties' '.gitignore'

if [ "$found" -ne 0 ]; then
  echo "Comments found"
  exit 1
fi
echo "No comments found"
