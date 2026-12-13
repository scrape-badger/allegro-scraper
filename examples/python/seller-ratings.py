"""List seller ratings with the ScrapeBadger Allegro Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/seller-ratings.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/allegro/seller-ratings
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

seller_id = "94972268"

response = requests.get(
    f"https://scrapebadger.com/v1/allegro/sellers/{seller_id}/ratings",
    headers={"X-API-Key": API_KEY},
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
