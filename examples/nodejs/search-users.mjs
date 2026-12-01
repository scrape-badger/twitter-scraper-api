// Search users with the ScrapeBadger Twitter Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/search-users.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/users/search-users

const params = new URLSearchParams({
  query: 'space agency',
});

const response = await fetch(`https://scrapebadger.com/v1/twitter/users/search_users?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
