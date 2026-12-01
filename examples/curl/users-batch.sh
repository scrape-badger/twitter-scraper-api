#!/usr/bin/env bash
# Get several profiles at once with the ScrapeBadger Twitter Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/users-batch.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/users/batch-get-users-by-usernames

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/twitter/users/batch_by_usernames" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'usernames=NASA,SpaceX,esa'
