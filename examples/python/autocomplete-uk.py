"""Get suggestions for the UK with the ScrapeBadger Google Autocomplete API.

The same endpoint as a searcher in the United Kingdom sees it.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/autocomplete-uk.py
Docs: https://docs.scrapebadger.com/api-reference/google/google-autocomplete/google-search-suggestions
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

response = requests.get(
    "https://scrapebadger.com/v1/google/autocomplete",
    headers={"X-API-Key": API_KEY},
    params={
        "q": "best pizza",
        "gl": "gb",
        "hl": "en",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
