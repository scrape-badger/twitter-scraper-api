#!/usr/bin/env bash
# Get trends for a location with the ScrapeBadger Twitter Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/trends.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/trends/get-trends-by-location

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/twitter/trends/place/23424977" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
