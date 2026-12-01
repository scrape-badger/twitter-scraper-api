#!/usr/bin/env bash
# Get tweets mentioning a user with the ScrapeBadger Twitter Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/user-mentions.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/users/get-user-mentions

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/twitter/users/NASA/mentions" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'count=10'
