#!/usr/bin/env bash
# List product reviews with the ScrapeBadger Allegro Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/product-reviews.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/allegro/product-reviews

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/allegro/products/3a7c61de-9af0-4d0d-b4b3-17c21650e362/reviews" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
