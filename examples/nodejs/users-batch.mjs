// Get several profiles at once with the ScrapeBadger Twitter Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/users-batch.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/users/batch-get-users-by-usernames

const params = new URLSearchParams({
  usernames: 'NASA,SpaceX,esa',
});

const response = await fetch(`https://scrapebadger.com/v1/twitter/users/batch_by_usernames?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
