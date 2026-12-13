#!/usr/bin/env bash
# Get offer with the ScrapeBadger Allegro Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/offer.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/allegro/offer

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/allegro/offers/18553287646" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
