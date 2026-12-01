// Get trends for a location with the ScrapeBadger Twitter Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/trends.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/trends/get-trends-by-location

const woeid = '23424977';

const response = await fetch(`https://scrapebadger.com/v1/twitter/trends/place/${encodeURIComponent(woeid)}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
