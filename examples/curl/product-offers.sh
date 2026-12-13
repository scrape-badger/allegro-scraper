#!/usr/bin/env bash
# Get product offers with the ScrapeBadger Allegro Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/product-offers.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/allegro/product-offers

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/allegro/products/bosch-filtr-oleju-opel-astra-j-1-3-cdti-2-0-cdti-insignia-a-2-0-cdti-3a7c61de-9af0-4d0d-b4b3-17c21650e362/offers" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
