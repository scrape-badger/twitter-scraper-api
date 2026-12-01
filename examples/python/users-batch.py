"""Get several profiles at once with the ScrapeBadger Twitter Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/users-batch.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/users/batch-get-users-by-usernames
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

response = requests.get(
    "https://scrapebadger.com/v1/twitter/users/batch_by_usernames",
    headers={"X-API-Key": API_KEY},
    params={
        "usernames": "NASA,SpaceX,esa",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
