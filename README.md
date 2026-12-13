# Delaware New Business Licenses: New Business Leads by Category and City

[![Apify Actor](https://img.shields.io/badge/Apify-Actor-blue?logo=apify)](https://apify.com/Turboextract/delaware-new-business-licenses)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pricing](https://img.shields.io/badge/pricing-%240.002%20per%20business-brightgreen)](#pricing)

**Export new Delaware business licenses with business name, trade name, category, license number, start date and address.** Contractors, retailers, restaurants, wholesalers, lessors, movers and services. Filter by category, city, ZIP or keyword. First licenses only by default. No API key.

Delaware's file lists 405 first licenses that started in the 30 days to 12 December: 278 for businesses based in the state and 127 from elsewhere. General services lead with 123, and 58 are contractors.

**Try it now →** [apify.com/Turboextract/delaware-new-business-licenses](https://apify.com/Turboextract/delaware-new-business-licenses)

---

## Why this exists

- Delaware publishes current licenses in one file, with renewals and new businesses mixed together.
- Nothing in the file says which licenses are new.
- Some categories are misspelled in the source, so simple searches miss them.
- Sellers want only the new businesses, by category and town.

---

## Who this is for

- **Accountants, payroll and tax** firms
- **Business insurance** agents
- **Banks, payments and POS** vendors
- **Web, signage and local marketing** agencies
- **Suppliers to contractors, shops and restaurants**

---

## What you get

```json
{
  "businessName": "NEW JOY LUCK INC",
  "tradeName": "NEW JOY LUCK INC",
  "category": "Retailer - Restaurant",
  "licenseNumber": "2026718299",
  "licenseStartDate": "2026-12-01",
  "licenseEndDate": "2026-12-31",
  "isNewLicense": true,
  "address": "570 PEOPLES PLAZA",
  "city": "Newark",
  "state": "DE",
  "zip": "19702",
  "country": "United States",
  "isOutOfState": false,
  "latitude": 39.63013,
  "longitude": -75.7477
}
```

---

## How it works

```mermaid
flowchart LR
    A[Days and filters] --> B[Delaware Division of Revenue licenses] --> C[Renewals removed by license number] --> D[Clean rows, newest first]
```

---

## Quick start

1. Click **Try for free**.
2. Set **Licensed within days**, like 30.
3. Add **Categories**, like `contractor`, or **Cities**, like `Wilmington`.
4. Click **Start**, then export to CSV, JSON, Excel or Google Sheets.

### API

```bash
curl -X POST "https://api.apify.com/v2/acts/Turboextract~delaware-new-business-licenses/run-sync-get-dataset-items?token=YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"categories":["contractor"],"licensedWithinDays":60,"maxResults":500}'
```

### Python

```python
from apify_client import ApifyClient

client = ApifyClient("YOUR_TOKEN")
run = client.actor("Turboextract/delaware-new-business-licenses").call(run_input={"categories":["restaurant","retailer"],"includeOutOfState":False})
for row in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(row["businessName"], row["category"], row["city"])
```

---

## Input fields

| Field | Default | What it does |
|---|---|---|
| `licensedWithinDays` | 30 | Licenses that started in the last N days |
| `categories` | – | Words in the license category |
| `excludeCategories` | – | Skip these categories |
| `includeOutOfState` | true | Include businesses based outside Delaware |
| `includeRenewals` | false | Also return renewed licenses |
| `cities` | – | City names |
| `zipCodes` | – | ZIP codes or prefixes |
| `keywords` | – | Words in the business or trade name |
| `maxResults` | 50 | Total cap per run |

---

## Pricing

**$0.002 per business delivered.** 1,000 businesses cost $2.

| Option | Cost |
|---|---|
| **Delaware New Business Licenses** | **$2 per 1,000 businesses** |
| Paid new business lists | $100s per month |
| Downloading and sorting the state file by hand | hours every month |

---

## Common use cases

- **New business outreach** in the first weeks
- **Contractor leads**, resident and non-resident
- **Territory lists** by city and ZIP
- **License checks** by name
- **Datasets** on new businesses for research or AI

---

## Tips for best results

- Set **Exclude categories** to `trade name` to skip records that only register a name.
- New licenses can reach the state file some weeks after they start, so use a 60 day window to catch late entries.
- These are businesses that operate in Delaware, not the many companies that are only incorporated there.

---

## Pairs well with

- [New Business Registrations](https://apify.com/Turboextract/new-business-registrations): new companies in five US states
- [Pennsylvania New Businesses](https://apify.com/Turboextract/pennsylvania-new-businesses): new registrations next door
- [NYC New Business Licenses](https://apify.com/Turboextract/nyc-new-business-licenses): new licensed businesses with phone

---

## FAQ

**Do I need a key?** No. The actor reads the Delaware Business Licenses dataset on data.delaware.gov.

**Are phone numbers included?** No. The state does not publish them.

**How does it tell new from renewed?** A Delaware license number starts with the year it was first issued. The actor compares that with the start date.

**Are sole proprietors included?** Yes, when the state licensed them under their own name.

**How fresh is the data?** The state updates the file daily.

---

## SEO keywords

Delaware business licenses, new Delaware businesses list, Delaware business leads, new business license data, Wilmington new businesses, Delaware contractor license list, Delaware business search export, new business leads API

---

## Support

- Actor page: https://apify.com/Turboextract/delaware-new-business-licenses
- Issues and questions: open an issue in this repo
- Community Discord: https://discord.gg/8SrXSCpvgj

Built and maintained by [Turboextract](https://apify.com/Turboextract) on the Apify platform.

---

## License

The documentation and examples in this repository are MIT licensed. The actor itself runs on the Apify platform.
