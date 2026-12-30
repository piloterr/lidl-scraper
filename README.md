<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=lidl-scraper"><img src="images/banner.png" alt="Lidl Scraper API by Piloterr – scrape Lidl data as JSON" width="100%"></a>
</p>

# Lidl Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=lidl-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Lidl Scraper API** lets you extract public data from Lidl as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Lidl Product API** — Read one Lidl online shop product by URL or product number: price, former price, stock, brand, rating, category and images.
- **Lidl Search API** — Search a Lidl online shop by keyword or search URL and get products with price, old price, brand and rating, to compare offers by country.

Use it for price monitoring, assortment tracking, competitor analysis, product research or catalog enrichment.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Lidl Product API](#lidl-product-api) | `/v2/lidl/product` | 100 | Read one Lidl online shop product by URL or product number |
| [Lidl Search API](#lidl-search-api) | `/v2/lidl/search` | 100 | Search a Lidl online shop by keyword or search URL and get products with price, old price, brand and rating, to compare offers by country. |

## Table of contents

- [How it works](#how-it-works)
- [Lidl Product API](#lidl-product-api)
- [Lidl Search API](#lidl-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=lidl-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Lidl Product API

Read one Lidl online shop product by URL or product number: price, former price, stock, brand, rating, category and images.

`GET | POST https://api.piloterr.com/v2/lidl/product` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A Lidl product URL, with /p/ in its path, or a product number of at least 6 digits, with or without a leading p. |
| `region` | string | — | Shop to use when query is a product number: fr, de, es, it, pl, nl, be, fr-be, nl-be, cs (or cz), sk, hu, ro, bg, hr, si, rs, lt, lv, ee, ie, gb (or uk), ch, at, dk, se, fi, pt or lu. Default fr, also used for an unknown… |
| `return_page_source` | boolean | — | When true, the answer holds the HTML of the product page in result instead of the parsed fields. Default false. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/lidl/product",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.lidl.fr/p/caterpillar-lot-de-3-paires-de-chaussettes-homme/p100336203001",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type LidlProduct = {
  url?: string;
  price?: number;
  title?: string;
  images?: string[];
  locale?: string;
  category?: string;
  currency?: string;
  in_stock?: boolean;
  image_url?: string;
  old_price?: number;
  product_id?: string;
  description?: unknown;
  availability?: string;
  availability_text?: string;
  discount_percentage?: number;
  brand?: string;
  rating?: number;
  review_count?: number;
};

const params = new URLSearchParams({
  "query": "https://www.lidl.fr/p/caterpillar-lot-de-3-paires-de-chaussettes-homme/p100336203001",
});

const response = await fetch(`https://api.piloterr.com/v2/lidl/product?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as LidlProduct;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/lidl/product
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.lidl.fr/p/caterpillar-lot-de-3-paires-de-chaussettes-homme/p100336203001"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "url": "https://www.lidl.fr/p/caterpillar-lot-de-3-paires-de-chaussettes-homme/p100336203001",
  "price": 4.99,
  "title": "CATERPILLAR Lot de 3 paires de chaussettes homme (Noir, 39-42)",
  "images": [
    "https://www.lidl.fr/assets/f2781ccbbcd3c8938fa7447c7801239f.jpeg",
    "https://www.lidl.fr/assets/b363091d5f366d9e0ab0d01769e0e0bd.jpeg"
  ],
  "locale": "fr-fr",
  "category": "Assortiment/Mode/Vêtements de travail/Gants & chaussettes",
  "currency": "EUR",
  "in_stock": true,
  "image_url": "https://www.lidl.fr/assets/f2781ccbbcd3c8938fa7447c7801239f.jpeg",
  "old_price": 16,
  "product_id": "100336203001",
  "description": null,
  "availability": "in_stock",
  "availability_text": "Disponible à la livraison"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `url` | string | URL of the product page. |
| `price` | number | Current price, or null when the page shows none. |
| `title` | string | Product title. |
| `images` | string[] | Image URLs, or null. |
| `locale` | string | Locale of the shop. |
| `category` | string | Category path in the shop. |
| `currency` | string | ISO currency code. |
| `in_stock` | boolean | Whether the product can be ordered online. |
| `image_url` | string | Main image. |
| `old_price` | integer | Former price, when the page shows one. |
| `product_id` | string | Lidl product number. |
| `description` | null | Description of the page, usually HTML, or null. |
| `availability` | string | in_stock or out_of_stock. |
| `availability_text` | string | Availability label shown by the shop. |
| `discount_percentage` | number | Discount in percent, when the page states it. |
| `brand` | string | Brand name, when given. |
| `rating` | number | Average customer rating, when given. |
| `review_count` | number | Number of ratings, when given. |

## Lidl Search API

Search a Lidl online shop by keyword or search URL and get products with price, old price, brand and rating, to compare offers by country.

`GET | POST https://api.piloterr.com/v2/lidl/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A keyword, or the URL of a Lidl search page (path `/q/search`). |
| `region` | string | — | Country of the shop when `query` is a keyword, `fr` by default: fr, de, es, it, pl, nl, be, cz, sk, hu, ro, bg, hr, si, rs, lt, lv, ee, ie, gb, ch, at, dk, se, fi, pt, lu. Ignored with a URL. |
| `page` | number | — | Page number starting at 1, up to 48 products per page. |
| `return_page_source` | boolean | — | When true, the answer is the raw HTML of the search page in a `result` field. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/lidl/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "perceuse",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type LidlSearch = {
  results?: {
    url?: string;
    brand?: string;
    price?: number;
    title?: string;
    images?: string[];
    locale?: string;
    rating?: number;
    currency?: string;
    image_url?: string;
    product_id?: string;
    review_count?: number;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "perceuse",
});

const response = await fetch(`https://api.piloterr.com/v2/lidl/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as LidlSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/lidl/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "perceuse"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "url": "https://www.lidl.fr/p/parkside-set-perceuse-visseuse-sans-fil-20-v-pabs-20-li-i9-avec-batterie-avec-chargeur/p100409263",
      "brand": "PARKSIDE®",
      "price": 48.99,
      "title": "PARKSIDE® Set perceuse-visseuse sans fil 20 V »PABS 20-Li I9« avec batterie – avec chargeur.",
      "images": [
        "https://www.lidl.fr/assets/gcp25fbadef6ac1415793aa0fcc0ed9c9e5.png",
        "https://www.lidl.fr/assets/gcpe69e14a4650a4994957762beb847bab6.png"
      ],
      "locale": "fr-fr",
      "rating": 4.8,
      "currency": "EUR",
      "image_url": "https://www.lidl.fr/assets/gcp25fbadef6ac1415793aa0fcc0ed9c9e5.png",
      "product_id": "100409263",
      "review_count": 54
    },
    {
      "url": "https://www.lidl.fr/p/parkside-perceuse-a-percussion-psbm-750-b3/p100397447",
      "brand": "PARKSIDE®",
      "price": 29.99,
      "title": "PARKSIDE® Perceuse à percussion, PSBM 750 B3",
      "images": [
        "https://www.lidl.fr/assets/gcpc5afec9935fe42bc8e9c60fcb490f37c.jpg",
        "https://www.lidl.fr/assets/gcpfe2a2198a31945f3a68215cb38441284.jpg"
      ],
      "locale": "fr-fr",
      "rating": 4.3,
      "currency": "EUR",
      "image_url": "https://www.lidl.fr/assets/gcpc5afec9935fe42bc8e9c60fcb490f37c.jpg",
      "product_id": "100397447",
      "review_count": 292
    }
  ],
  "pagination": {
    "next": "https://www.lidl.fr/q/search?q=perceuse&offset=48&fetchsize=48",
    "page": 1,
    "per_page": 48,
    "total_pages": 4,
    "total_results": 156
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Products: product_id, title, url, image_url, images, price, old_price, discount_percentage, currency, locale, brand, rating, review_count. |
| `results[].url` | string |  |
| `results[].brand` | string |  |
| `results[].price` | number |  |
| `results[].title` | string |  |
| `results[].images` | string[] |  |
| `results[].locale` | string |  |
| `results[].rating` | number |  |
| `results[].currency` | string |  |
| `results[].image_url` | string |  |
| `results[].product_id` | string |  |
| `results[].review_count` | integer |  |
| `pagination` | object | page, per_page, total_results, total_pages, next. |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Product | Search |
|---|---|---|
| cURL (Bash) | [`product`](examples/curl/product.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`product`](examples/php/product.php) | [`search`](examples/php/search.php) |
| C# | [`product`](examples/csharp/Product.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`product`](examples/go/product.go) | [`search`](examples/go/search.go) |
| Java | [`product`](examples/java/ProductExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`product`](examples/ruby/product.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`product`](examples/nodejs/product.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Price monitoring** — Track prices, promotions and availability over time to react to competitors.
- **Assortment & catalog tracking** — Follow new products, delisted items and category changes.
- **Competitor analysis** — Benchmark ranges, brands and positioning across retailers.
- **Product research** — Spot best-sellers and trends from search results.
- **Catalog enrichment** — Pull titles, images and attributes into your PIM or marketplace listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Lidl plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=lidl-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Lidl?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/lidl/product` **100**, `/v2/lidl/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=lidl-scraper) for plans.

### What data does the Lidl API return?

Each endpoint returns structured JSON: **Lidl Product** — `url`, `price`, `title`, `images`, `locale`, `category`; **Lidl Search** — `results[]`, `results[].url`, `results[].brand`, `results[].price`, `results[].title`, `results[].images`.

### How do I paginate Lidl results?

Use the `page` parameter and keep requesting while the response indicates more results.

### Can I target a specific country or language?

Yes, use `region` — see the parameter tables above for accepted values.

### Can I get the raw HTML instead of JSON?

Yes. Set `return_page_source=true` and the response becomes `{"result": "..."}` with the page source.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [About You Scraper API](https://github.com/piloterr/aboutyou-scraper)
- [Action Scraper API](https://github.com/piloterr/action-scraper)
- [Adidas Scraper API](https://github.com/piloterr/adidas-scraper)
- [Aeromotors Scraper API](https://github.com/piloterr/aeromotors-scraper)
- [Aldi Scraper API](https://github.com/piloterr/aldi-scraper)
- [Alibaba Scraper API](https://github.com/piloterr/alibaba-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=lidl-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=lidl-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=lidl-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=lidl-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Lidl is a trademark of its respective owner. This repository is not affiliated with or endorsed by Lidl. Examples are released under the MIT license.</sub>
