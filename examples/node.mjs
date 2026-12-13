// Delaware New Business Licenses - Node.js example
// npm install apify-client
// APIFY_TOKEN=your_token node node.mjs
import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

// New shops and restaurants based in Delaware
const run = await client.actor('Turboextract/delaware-new-business-licenses').call({
    "categories": [
        "restaurant",
        "retailer"
    ],
    "includeOutOfState": false,
    "maxResults": 200
});

const { items } = await client.dataset(run.defaultDatasetId).listItems();
for (const item of items) {
    console.log(item.businessName, item.category, item.city);
}
