#!/usr/bin/env bash
#MISE description="Check exercise"
#USAGE arg "<exercise_id>" help="exercise id"

set -euo pipefail

LAB_ROOT="$MISE_PROJECT_ROOT"
LAB_EXERCISE_ID="$usage_exercise_id"
LAB_MATERIAL_DIR="$(realpath -m "$LAB_ROOT/materials/$LAB_EXERCISE_ID")"
LAB_WORK_DIR="$(realpath -m "$LAB_ROOT/exercises/$LAB_EXERCISE_ID")"

if [[ ! -d "$LAB_MATERIAL_DIR" || "$LAB_MATERIAL_DIR" != "$LAB_ROOT/materials/"* ]]; then
  echo "Invalid exercise id: $LAB_EXERCISE_ID" >&2
  exit 2
fi

if [[ ! -f "$LAB_MATERIAL_DIR/exercise.json" ]]; then
  echo "Exercise metadata for $LAB_EXERCISE_ID is not found" >&2
  exit 2
fi

if [[ ! -d "$LAB_WORK_DIR" ||
      "$LAB_WORK_DIR" != "$LAB_ROOT/exercises/"* ||
      ! -f "$LAB_WORK_DIR/exercise.json" ]]; then
  echo "Exercise $LAB_EXERCISE_ID is not initialized" >&2
  exit 2
fi

if [[ ! -f "$LAB_MATERIAL_DIR/tests/check.sh" ]]; then
  echo "Test file for $LAB_EXERCISE_ID is not found" >&2
  exit 2
fi

export LAB_ROOT LAB_EXERCISE_ID LAB_MATERIAL_DIR LAB_WORK_DIR

cd "$LAB_WORK_DIR"
exec bash "$LAB_MATERIAL_DIR/tests/check.sh"
