#!/usr/bin/env bash
# Get suggestions for a product name with the ScrapeBadger Google Autocomplete API.
# The same endpoint for a product. Suggestions Google knows as entities have `type`
# `entity`, an `entity_name` and a `thumbnail`.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/autocomplete-brand.sh
# Docs: https://docs.scrapebadger.com/api-reference/google/google-autocomplete/google-search-suggestions

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/google/autocomplete" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'q=iphone 17'
