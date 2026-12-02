#!/usr/bin/env bash
set -euo pipefail

SUB_ID=$(az account show --query id --output tsv)
SCOPE="/subscriptions/$SUB_ID"
REQ_RG_DEF=$(az policy definition list --query "[?displayName=='Require a tag on resource groups'].name | [0]" --output tsv)
INH_RG_DEF=$(az policy definition list --query "[?displayName=='Inherit a tag from the resource group if missing'].name | [0]" --output tsv)

for TAG in owner environment project costcenter expiry; do
  az policy assignment create --name "req-rg-tag-$TAG" \
    --display-name "Require tag $TAG on resource groups" \
    --policy "$REQ_RG_DEF" --params "{\"tagName\":{\"value\":\"$TAG\"}}" \
    --scope "$SCOPE" --output none

  az policy assignment create --name "inh-rg-tag-$TAG" \
    --display-name "Inherit tag $TAG from resource group if missing" \
    --policy "$INH_RG_DEF" --params "{\"tagName\":{\"value\":\"$TAG\"}}" \
    --scope "$SCOPE" --mi-system-assigned --location southeastasia \
    --identity-scope "$SCOPE" --role Contributor --output none
done
