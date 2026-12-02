#!/usr/bin/env bash
# Removes the Day 4 policy assignments if they ever get in the way
for TAG in owner environment project costcenter expiry; do
  az policy assignment delete --name "req-rg-tag-$TAG" 2>/dev/null
  az policy assignment delete --name "inh-rg-tag-$TAG" 2>/dev/null
done
az policy assignment list --query "[].name" --output table
