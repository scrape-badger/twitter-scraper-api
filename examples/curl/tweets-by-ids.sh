#!/usr/bin/env bash
# Get tweets by IDs with the ScrapeBadger Twitter Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/tweets-by-ids.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/tweets/get-tweets-by-ids

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/twitter/tweets/" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'tweets=20,2127782287756386468'
