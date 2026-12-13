// Browse category with the ScrapeBadger Allegro Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/category.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/allegro/category

const category = 'smartfony-i-telefony-komorkowe-165';

const response = await fetch(`https://scrapebadger.com/v1/allegro/categories/${encodeURIComponent(category)}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
