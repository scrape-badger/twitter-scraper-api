"""Get trends for a location with the ScrapeBadger Twitter Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/trends.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/trends/get-trends-by-location
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

woeid = "23424977"

response = requests.get(
    f"https://scrapebadger.com/v1/twitter/trends/place/{woeid}",
    headers={"X-API-Key": API_KEY},
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
