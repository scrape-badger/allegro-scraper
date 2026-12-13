#!/usr/bin/env bash
# Search offers with the ScrapeBadger Allegro Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/allegro/search

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/allegro/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=iphone 15'
