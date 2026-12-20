#!/usr/bin/env bash
#MISE description="Copy templates"
#USAGE arg "<template>" help="The template to copy"
#USAGE flag "-d --dest <dest>" help="destination of template"

set -euo pipefail

templates_dir="$(realpath -e "$MISE_PROJECT_ROOT/templates")"
source_dir="$(realpath -e "$templates_dir/$usage_template")"
dest_dir="$MISE_ORIGINAL_CWD/${usage_dest:-}"

if [[ ! -d "$source_dir" || "$source_dir" != "$templates_dir/"* ]]; then
  echo "Invalid template: $usage_template" >&2
  exit 1
fi

mkdir -p "$dest_dir"
cp -r --update=none "$source_dir/." "$dest_dir"
