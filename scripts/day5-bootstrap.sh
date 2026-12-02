#!/usr/bin/env bash
set -euo pipefail

# Private settings: OWNER, EMAIL, BUDGET_AMOUNT (never committed)
source "$HOME/.azure-lab.env"

LOC=southeastasia
RG_GOV=rg-governance-dev-sea-001
RG_LAB=rg-labfoundation-dev-sea-001
AG=ag-budget-alerts-dev-001
TAGS="owner=${OWNER} environment=dev project=labfoundation costcenter=personal expiry=none"
START=$(date -u +%Y-%m-01)
END=$(date -u -d "+2 years" +%Y-%m-01)

echo "== Resource groups (all five tags, so the Day 4 policy passes) =="
az group create --name "$RG_GOV" --location "$LOC" --tags $TAGS --output none
az group create --name "$RG_LAB" --location "$LOC" --tags $TAGS --output none

echo "== Action group (global resource) =="
az monitor action-group create \
  --resource-group "$RG_GOV" --name "$AG" --short-name BudgetAlert \
  --location global --action email me "$EMAIL" --tags $TAGS --output none
AG_ID=$(az monitor action-group show --resource-group "$RG_GOV" --name "$AG" --query id --output tsv)

echo "== Budget (Bicep) =="
PARAMS=$(mktemp)
cat > "$PARAMS" <<JSON
{
  "\$schema": "https://schema.management.azure.com/schemas/2015-01-01/deploymentParameters.json#",
  "contentVersion": "1.0.0.0",
  "parameters": {
    "amount":        { "value": ${BUDGET_AMOUNT} },
    "startDate":     { "value": "${START}" },
    "endDate":       { "value": "${END}" },
    "contactEmails": { "value": ["${EMAIL}"] },
    "contactGroups": { "value": ["${AG_ID}"] }
  }
}
JSON

if [[ "${1:-}" == "--what-if" ]]; then
  az deployment sub what-if --location "$LOC" --template-file "$HOME/iac/budget.bicep" --parameters "@$PARAMS"
else
  az deployment sub create --name budget-sub-monthly-001 --location "$LOC" \
    --template-file "$HOME/iac/budget.bicep" --parameters "@$PARAMS" --output none
  echo "deployed"
fi
rm -f "$PARAMS"
