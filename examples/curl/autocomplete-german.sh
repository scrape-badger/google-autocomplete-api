#!/usr/bin/env bash
# Get suggestions in German with the ScrapeBadger Google Autocomplete API.
# The same endpoint for Germany, in German.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/autocomplete-german.sh
# Docs: https://docs.scrapebadger.com/api-reference/google/google-autocomplete/google-search-suggestions

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/google/autocomplete" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'q=wie kann man' \
  --data-urlencode 'gl=de' \
  --data-urlencode 'hl=de'
