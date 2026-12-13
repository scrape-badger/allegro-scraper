#!/usr/bin/env bash
# Get seller offers with the ScrapeBadger Allegro Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/seller-offers.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/allegro/seller-offers

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/allegro/sellers/Auto_Prima/offers" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
