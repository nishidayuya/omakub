#!/bin/bash

echo "Enter identification for git and autocomplete..."
if [[ "${OMAKUB_USER_NAME:-unspecified}" == "unspecified" ]]; then
  SYSTEM_NAME=$(getent passwd "$USER" | cut -d ':' -f 5 | cut -d ',' -f 1)
  export OMAKUB_USER_NAME=$(gum input --placeholder "Enter full name" --value "$SYSTEM_NAME" --prompt "Name> ")
fi
if [[ "${OMAKUB_USER_EMAIL:-unspecified}" == "unspecified" ]]; then
  export OMAKUB_USER_EMAIL=$(gum input --placeholder "Enter email address" --prompt "Email> ")
fi
