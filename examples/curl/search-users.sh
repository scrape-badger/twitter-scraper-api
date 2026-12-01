#!/usr/bin/env bash
# Search users with the ScrapeBadger Twitter Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search-users.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/users/search-users

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/twitter/users/search_users" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=space agency'
