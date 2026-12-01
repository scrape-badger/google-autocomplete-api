// Get suggestions for a product name with the ScrapeBadger Google Autocomplete API.
//
// The same endpoint for a product. Suggestions Google knows as entities have `type`
// `entity`, an `entity_name` and a `thumbnail`.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/autocomplete-brand.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/google/google-autocomplete/google-search-suggestions

const params = new URLSearchParams({
  q: 'iphone 17',
});

const response = await fetch(`https://scrapebadger.com/v1/google/autocomplete?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
