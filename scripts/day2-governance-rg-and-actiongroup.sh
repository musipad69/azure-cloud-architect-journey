#!/usr/bin/env bash
set -euo pipefail

# OWNER and EMAIL come from a private file that is never committed
source "$HOME/.azure-lab.env"

LOC=southeastasia
RG=rg-governance-dev-sea-001
TAGS="owner=${OWNER} environment=dev project=labfoundation costcenter=personal expiry=none"

az group create --name "$RG" --location "$LOC" --tags $TAGS

# Action groups are global resources, so --location global is required
az monitor action-group create \
  --resource-group "$RG" \
  --name ag-budget-alerts-dev-001 \
  --short-name BudgetAlert \
  --location global \
  --action email me "$EMAIL" \
  --tags $TAGS
