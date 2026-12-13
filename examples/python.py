"""Delaware New Business Licenses - Python example.

pip install apify-client
export APIFY_TOKEN=your_token
"""
import os

from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

# New contractors in the last 60 days
run = client.actor("Turboextract/delaware-new-business-licenses").call(run_input={
    "categories": [
        "contractor"
    ],
    "licensedWithinDays": 60,
    "maxResults": 500
})

# Stream every item
for item in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(item.get("businessName"), item.get("category"), item.get("city"))

# Or fetch one page of items
page = client.dataset(run["defaultDatasetId"]).list_items(limit=100)
print(f"{page.total} items in dataset")
