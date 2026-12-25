#!/bin/sh
# Copy Matt Pocock skill folders from an extracted source archive into
# the current user's ~/.agents/skills directory.

set -eu

usage() {
  echo "Usage: $0 <extracted-mattpocock-skills-dir>" >&2
  echo "Example: $0 \"\$HOME/Downloads/skills-main\"" >&2
  exit 1
}

if [ "$#" -ne 1 ]; then
  usage
fi

src=$1
if [ ! -d "$src" ]; then
  echo "Not a directory: $src" >&2
  exit 1
fi

if [ -d "$src/skills/engineering" ] && [ -d "$src/skills/productivity" ]; then
  skills_root="$src/skills"
elif [ -d "$src/engineering" ] && [ -d "$src/productivity" ]; then
  skills_root="$src"
else
  echo "Could not find skills/engineering and skills/productivity under $src" >&2
  exit 1
fi

if [ -z "${HOME:-}" ]; then
  echo "HOME is not set" >&2
  exit 1
fi

dest="$HOME/.agents/skills"
mkdir -p "$dest"

copied=0
skipped=0

copy_group() {
  group=$1
  group_dir="$skills_root/$group"
  for dir in "$group_dir"/*; do
    [ -d "$dir" ] || continue
    [ -f "$dir/SKILL.md" ] || continue
    name=$(basename "$dir")
    if [ -e "$dest/$name" ]; then
      echo "skip existing: $name"
      skipped=$((skipped + 1))
      continue
    fi
    cp -R "$dir" "$dest/$name"
    echo "copied: $name"
    copied=$((copied + 1))
  done
}

copy_group engineering
copy_group productivity

echo "copied $copied skill folder(s), skipped $skipped existing folder(s)"
echo "destination: $dest"

fail=0
for name in grill-me grilling setup-matt-pocock-skills; do
  skill_md="$dest/$name/SKILL.md"
  if [ -f "$skill_md" ]; then
    echo "ok: $skill_md"
  else
    echo "missing: $skill_md" >&2
    fail=1
  fi
done

exit "$fail"
