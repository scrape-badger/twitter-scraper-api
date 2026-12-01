#!/usr/bin/env bash
# Get a user profile with the ScrapeBadger Twitter Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/user.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/users/get-user-by-username

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/twitter/users/NASA/by_username" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
