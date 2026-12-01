"""Get a user's latest tweets with the ScrapeBadger Twitter Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/user-tweets.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/users/get-user-tweets
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

username = "NASA"

response = requests.get(
    f"https://scrapebadger.com/v1/twitter/users/{username}/latest_tweets",
    headers={"X-API-Key": API_KEY},
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
