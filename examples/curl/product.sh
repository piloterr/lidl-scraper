#!/usr/bin/env bash
# Lidl Product API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./product.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/lidl/product" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.lidl.fr/p/caterpillar-lot-de-3-paires-de-chaussettes-homme/p100336203001
