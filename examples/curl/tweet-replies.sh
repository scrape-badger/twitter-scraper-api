#!/usr/bin/env bash
# Get replies to a tweet with the ScrapeBadger Twitter Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/tweet-replies.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/tweets/get-tweet-replies

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/twitter/tweets/tweet/20/replies" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
