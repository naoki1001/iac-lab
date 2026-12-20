#!/usr/bin/env bash
#MISE description="Initialize exercises"
#USAGE arg "<path>" help="The path of exercise materials"

set -euo pipefail

materials_root="$(realpath -e "$MISE_PROJECT_ROOT/materials")"
search_dir="$(realpath -e "$materials_root/$usage_path")"

if [[ ! -d "$search_dir" || "$search_dir" != "$materials_root/"* ]]; then
  echo "Invalid path: $usage_path" >&2
  exit 1
fi

mapfile -d '' -t exercise_files < <(
  find "$search_dir" \
    -type d -name 'tests' -prune -o \
    -type f -name 'exercise.json' -print0
)
wait "$!"

if (( ${#exercise_files[@]} == 0 )); then
  echo "Exercise not found" >&2
  exit 1
fi

for exercise_file in "${exercise_files[@]}"; do
  exercise_dir="$(dirname "$exercise_file")"
  exercise_id="$(realpath --relative-to="$materials_root" "$exercise_dir")"

  echo "Exercise: $exercise_id"
  dest_dir="$MISE_PROJECT_ROOT/exercises/$exercise_id"

  if [[ -e "$dest_dir" || -L "$dest_dir" ]]; then
    echo "Skipping existing exercise: $exercise_id"
    continue
  fi

  mapfile -t templates < <(
    jq -r '.templates[]' "$exercise_file"
  )
  wait "$!"
  (
    parent_dir="$(dirname "$dest_dir")"
    mkdir -p "$parent_dir"
    work_dir="$(mktemp -d -p "$parent_dir")"
    trap 'rm -rf -- "$work_dir"' EXIT
    cd "$work_dir"
    for template in "${templates[@]}"; do
      echo "  Template: $template"
      mise run template:copy "$template"
    done
    tar -C "$exercise_dir" --anchored --exclude='./tests' -cf - . | tar -C "$work_dir" -xf -
    mv -T "$work_dir" "$dest_dir"
    echo "Initialized exercise: $exercise_id"
  )
done
