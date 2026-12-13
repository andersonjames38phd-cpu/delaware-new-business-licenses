#!/usr/bin/env bash
# Delaware New Business Licenses - curl examples
# Replace YOUR_TOKEN with an Apify API token (https://console.apify.com/account/integrations).

set -euo pipefail

ACTOR="Turboextract~delaware-new-business-licenses"
TOKEN="${APIFY_TOKEN:-YOUR_TOKEN}"

# 1. New contractors in the last 60 days (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "categories": [
      "contractor"
    ],
    "licensedWithinDays": 60,
    "maxResults": 500
  }'

# 2. New shops and restaurants based in Delaware (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "categories": [
      "restaurant",
      "retailer"
    ],
    "includeOutOfState": false,
    "maxResults": 200
  }'

# 3. New businesses in Wilmington (wait and get the dataset items in one call)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/run-sync-get-dataset-items?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "cities": [
      "Wilmington"
    ],
    "licensedWithinDays": 60,
    "maxResults": 200
  }'
