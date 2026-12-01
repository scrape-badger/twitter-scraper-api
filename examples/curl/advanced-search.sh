#!/usr/bin/env bash
# Search tweets with the ScrapeBadger Twitter Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/advanced-search.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/tweets/advanced-search

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/twitter/tweets/advanced_search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=from:NASA filter:media' \
  --data-urlencode 'query_type=Latest' \
  --data-urlencode 'count=10'
