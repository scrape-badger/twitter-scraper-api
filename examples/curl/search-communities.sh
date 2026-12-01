#!/usr/bin/env bash
# Search communities with the ScrapeBadger Twitter Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search-communities.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/communities/search-communities

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/twitter/communities/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=AI'
