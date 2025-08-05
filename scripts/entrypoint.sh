#!/usr/bin/env bash

folder="$1"

if ! [ -d "$folder" ]; then
  echo "Folder '$folder' invalid"
  exit 1
fi

uid="$(stat -c %u "$folder")"
gid="$(stat -c %g "$folder")"

gosu "${uid}:${gid}" /app/decompile_all.sh "${folder}"