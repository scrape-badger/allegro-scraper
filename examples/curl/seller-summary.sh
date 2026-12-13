#!/usr/bin/env bash
# Get seller summary with the ScrapeBadger Allegro Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/seller-summary.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/allegro/seller-summary

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/allegro/sellers/Auto_Prima/summary" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
