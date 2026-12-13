// Get product offers with the ScrapeBadger Allegro Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/product-offers.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/allegro/product-offers

const product = 'bosch-filtr-oleju-opel-astra-j-1-3-cdti-2-0-cdti-insignia-a-2-0-cdti-3a7c61de-9af0-4d0d-b4b3-17c21650e362';

const response = await fetch(`https://scrapebadger.com/v1/allegro/products/${encodeURIComponent(product)}/offers`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
