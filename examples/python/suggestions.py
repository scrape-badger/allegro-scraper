"""Get suggestions with the ScrapeBadger Allegro Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/suggestions.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/allegro/suggestions
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

response = requests.get(
    "https://scrapebadger.com/v1/allegro/suggestions",
    headers={"X-API-Key": API_KEY},
    params={
        "query": "iphone",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
