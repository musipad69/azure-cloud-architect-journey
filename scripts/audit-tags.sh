#!/usr/bin/env bash
echo "== Resource groups missing required tags =="
az group list --query "[?tags.owner==null || tags.environment==null || tags.project==null || tags.costcenter==null || tags.expiry==null].name" --output table
echo; echo "== Resources missing an owner tag =="
az resource list --query "[?tags.owner==null].{name:name, group:resourceGroup, type:type}" --output table
