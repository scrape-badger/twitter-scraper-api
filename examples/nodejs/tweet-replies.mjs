// Get replies to a tweet with the ScrapeBadger Twitter Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/tweet-replies.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/tweets/get-tweet-replies

const tweetId = '20';

const response = await fetch(`https://scrapebadger.com/v1/twitter/tweets/tweet/${encodeURIComponent(tweetId)}/replies`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
