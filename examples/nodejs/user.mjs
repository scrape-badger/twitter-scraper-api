// Get a user profile with the ScrapeBadger Twitter Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/user.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/users/get-user-by-username

const username = 'NASA';

const response = await fetch(`https://scrapebadger.com/v1/twitter/users/${encodeURIComponent(username)}/by_username`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
