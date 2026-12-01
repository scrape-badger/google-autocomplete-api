"""Get suggestions for a product name with the ScrapeBadger Google Autocomplete API.

The same endpoint for a product. Suggestions Google knows as entities have `type`
`entity`, an `entity_name` and a `thumbnail`.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/autocomplete-brand.py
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
        "q": "iphone 17",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
