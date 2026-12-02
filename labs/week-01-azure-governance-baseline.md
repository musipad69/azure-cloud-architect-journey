# Week 1: Azure governance baseline

## Goal
Set up a cost-safe Azure subscription with a documented, policy-enforced naming and tagging standard.

## What I built
- Pay-as-you-go subscription with MFA and a budget (actual 50/80/100% plus forecast alert)
- Action group for notifications (global resource)
- Cloud Shell with persistent storage
- Naming and tagging standard (see docs/azure-naming-tagging.md)
- Azure Policy: require tags on resource groups, inherit tags to resources
- Budget deployed as code (iac/budget.bicep)

## What I learned
- <write 3 to 5 points in your own words>

## What went wrong and how I fixed it
- Action groups are global: `--location global` is required.
- Cloud Shell started ephemeral until I reset user settings.
- <add your own>
