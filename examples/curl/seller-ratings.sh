#!/usr/bin/env bash
# List seller ratings with the ScrapeBadger Allegro Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/seller-ratings.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/allegro/seller-ratings

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/allegro/sellers/94972268/ratings" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
