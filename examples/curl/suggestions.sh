#!/usr/bin/env bash
# Get suggestions with the ScrapeBadger Allegro Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/suggestions.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/allegro/suggestions

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/allegro/suggestions" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=iphone'
