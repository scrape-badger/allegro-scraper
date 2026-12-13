"""Get representative offer with the ScrapeBadger Allegro Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/representative-offer.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/allegro/representative-offer
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

product_id = "3a7c61de-9af0-4d0d-b4b3-17c21650e362"

response = requests.get(
    f"https://scrapebadger.com/v1/allegro/products/{product_id}/representative-offer",
    headers={"X-API-Key": API_KEY},
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
