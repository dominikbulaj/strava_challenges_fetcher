#!/usr/bin/env bash

START_ID=$(cat next_id)
END_ID=$((START_ID + 20))
echo "Checking challenges from ID ${START_ID} to ${END_ID}"

for i in $(seq "$START_ID" $END_ID); do
  CURL_URL="https://www.strava.com/challenges/${i}"
  TITLE=$(curl -s "$CURL_URL" -H "User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36"  | awk -F "[<>]" '/<title>/ {print $3}')
  if [ "$TITLE" ]; then
    echo "${CURL_URL} - ${TITLE}"
    echo $((i + 1)) >next_id #save last available challenge id to file
  fi
done
