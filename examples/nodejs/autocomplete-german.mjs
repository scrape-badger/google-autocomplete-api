// Get suggestions in German with the ScrapeBadger Google Autocomplete API.
//
// The same endpoint for Germany, in German.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/autocomplete-german.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/google/google-autocomplete/google-search-suggestions

const params = new URLSearchParams({
  q: 'wie kann man',
  gl: 'de',
  hl: 'de',
});

const response = await fetch(`https://scrapebadger.com/v1/google/autocomplete?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
