#!/usr/bin/env bash
# Get a user's latest tweets with the ScrapeBadger Twitter Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/user-tweets.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/users/get-user-tweets

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/twitter/users/NASA/latest_tweets" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
