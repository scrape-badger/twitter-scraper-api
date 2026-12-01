"""Get replies to a tweet with the ScrapeBadger Twitter Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/tweet-replies.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/tweets/get-tweet-replies
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

tweet_id = "20"

response = requests.get(
    f"https://scrapebadger.com/v1/twitter/tweets/tweet/{tweet_id}/replies",
    headers={"X-API-Key": API_KEY},
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
