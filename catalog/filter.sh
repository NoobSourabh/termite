#!/usr/bin/env bash
# Filter frontend UI resources from catalog/resources.json
# Usage: ./catalog/filter.sh [--pricing free|freemium|...] [--category motion-effects] [--mcp] [--mobile] [--json]
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
CATALOG="$ROOT/catalog/resources.json"

if ! command -v jq >/dev/null 2>&1; then
  echo "jq is required. Install: brew install jq" >&2
  exit 1
fi

PRICING=""
CATEGORY=""
MCP=false
MOBILE=false
JSON=false

while [[ $# -gt 0 ]]; do
  case "$1" in
    --pricing) PRICING="$2"; shift 2 ;;
    --category) CATEGORY="$2"; shift 2 ;;
    --mcp) MCP=true; shift ;;
    --mobile) MOBILE=true; shift ;;
    --json) JSON=true; shift ;;
    -h|--help)
      echo "Usage: filter.sh [--pricing MODEL] [--category CAT] [--mcp] [--mobile] [--json]"
      echo "See catalog/FILTERS.md for all filter dimensions."
      exit 0
      ;;
    *) echo "Unknown option: $1" >&2; exit 1 ;;
  esac
done

JQ='.resources[]'
[[ -n "$PRICING" ]] && JQ="$JQ | select(.pricingModel == \"$PRICING\")"
[[ -n "$CATEGORY" ]] && JQ="$JQ | select(.categories | index(\"$CATEGORY\"))"
[[ "$MCP" == true ]] && JQ="$JQ | select(.mcpSupport == true)"
[[ "$MOBILE" == true ]] && JQ="$JQ | select(.platforms | index(\"mobile\"))"

if [[ "$JSON" == true ]]; then
  jq "[$JQ]" "$CATALOG"
else
  jq -r "$JQ | \"\(.name)\t\(.pricingModel)\t\(.url)\"" "$CATALOG" | column -t -s $'\t'
fi
