"""Get tweets by IDs with the ScrapeBadger Twitter Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/tweets-by-ids.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/tweets/get-tweets-by-ids
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

response = requests.get(
    "https://scrapebadger.com/v1/twitter/tweets/",
    headers={"X-API-Key": API_KEY},
    params={
        "tweets": "20,2127782287756386468",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
