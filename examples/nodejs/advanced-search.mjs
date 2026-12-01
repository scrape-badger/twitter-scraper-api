// Search tweets with the ScrapeBadger Twitter Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/advanced-search.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/tweets/advanced-search

const params = new URLSearchParams({
  query: 'from:NASA filter:media',
  query_type: 'Latest',
  count: '10',
});

const response = await fetch(`https://scrapebadger.com/v1/twitter/tweets/advanced_search?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
