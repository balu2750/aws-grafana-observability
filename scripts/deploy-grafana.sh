#!/bin/bash

GRAFANA_URL=$1
API_KEY=$2

curl -X POST "$GRAFANA_URL/api/dashboards/db" \
  -H "Authorization: Bearer $API_KEY" \
  -H "Content-Type: application/json" \
  -d @grafana/dashboard.json
