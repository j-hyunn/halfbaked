#!/bin/sh
# Each skill must work when it is installed on its own, so shared files are copied.
# Edit them in skills/halfbaked/references, then run this script.
# The version is copied too. Change it in skills/halfbaked/SKILL.md.
# With --check, change nothing and fail if a copy is out of date.
set -eu
cd "$(dirname "$0")/../skills"
status=0

sync() {
  skill=$1
  shift
  for name in "$@"; do
    from="halfbaked/references/$name.md"
    to="$skill/references/$name.md"
    if [ "$mode" = "--check" ]; then
      cmp -s "$from" "$to" || { echo "out of date: skills/$to"; status=1; }
    else
      mkdir -p "$skill/references"
      cp "$from" "$to"
    fi
  done
}

mode=${1:-}
sync halfbaked-baker baker existing-document format ai-features
sync halfbaked-pantry pantry
sync halfbaked-cutter cutter
sync halfbaked-oven oven format ai-features
sync halfbaked-toothpick toothpick format ai-features

version=$(sed -n 's/^  version: //p' halfbaked/SKILL.md)
for file in halfbaked-*/SKILL.md; do
  [ "$(sed -n 's/^  version: //p' "$file")" = "$version" ] && continue
  if [ "$mode" = "--check" ]; then
    echo "version differs: skills/$file"
    status=1
  else
    sed "s/^  version: .*/  version: $version/" "$file" > "$file.tmp"
    mv "$file.tmp" "$file"
  fi
done
exit $status
