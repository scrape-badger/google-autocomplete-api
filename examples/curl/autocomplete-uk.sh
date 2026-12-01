#!/usr/bin/env bash
# Get suggestions for the UK with the ScrapeBadger Google Autocomplete API.
# The same endpoint as a searcher in the United Kingdom sees it.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/autocomplete-uk.sh
# Docs: https://docs.scrapebadger.com/api-reference/google/google-autocomplete/google-search-suggestions

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/google/autocomplete" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'q=best pizza' \
  --data-urlencode 'gl=gb' \
  --data-urlencode 'hl=en'
