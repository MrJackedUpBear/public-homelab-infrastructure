#!/bin/sh

APPS_DIR="./apps"

for dir in "$APPS_DIR"/*/; do
  # Skip if no subdirectories match
  [ -d "$dir" ] || continue

  if [ -f "${dir}docker-compose.yml" ]; then
    echo "Converting ${dir}docker-compose.yml..."
    (
      cd "$dir" || exit 1
      kompose convert -f docker-compose.yml -o ../../../kubernetes/apps/newApps/
    )
  else
    echo "Skipping $dir (no docker-compose.yml found)"
  fi
done
