#!/usr/bin/env bash

folder="$1"

if ! [ -d "$folder" ]; then
  echo "Folder '$folder' invalid"
  exit 1
fi

cd "$folder" || exit 1

shopt -s globstar nullglob
trap "exit" INT

failed=()
for file in **/*.pyc; do
  dir="$(dirname "$file")"
  base="$(basename -s .pyc "$file")"
  out="${dir}/${base}.py"

  echo "#### ${file}"
  if ! python /app/unpyc3.py "$file" > "$out"; then
    rm "$out"
    failed+=("$file")
  fi
done

echo -e "\nFinished"

if [ ${#failed[@]} -gt 0 ]; then
  echo -e "\nFailed files:"
  printf ' - %s\n' "${failed[@]}"
fi