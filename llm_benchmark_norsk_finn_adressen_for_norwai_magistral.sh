#!/bin/bash

api_url=$1
model=$2
tmpfile=$(mktemp)
trap 'rm -f "$tmpfile"' EXIT
jq -n --rawfile content "Norge_wiki_finn adressen_for_norwai_magistral.txt" --arg model "$model" '{model: $model, messages: [{role: "user", content: $content}]}' > "$tmpfile"

curl -m 1200 -sS "${api_url}" \
  -H "Authorization: Bearer ${LLM_API_KEY}" \
  -H "Content-Type: application/json" \
  --data-binary @"$tmpfile" | jq -r '.choices[0].message.content'

