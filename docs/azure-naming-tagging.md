# Azure Naming and Tagging Standard

Version 1.0. Scope: personal learning subscription.

## 1. Naming pattern
`<type>-<workload>-<env>-<region>-<instance>`

| Component | Rule | Example |
|---|---|---|
| type | Abbreviation from Microsoft's recommended list | rg, ag |
| workload | Short lowercase purpose | governance, labfoundation |
| env | dev, test, prod | dev |
| region | Short code (see table) | sea |
| instance | Three digits | 001 |

Examples: `rg-governance-dev-sea-001`, `ag-budget-alerts-dev-001`

## 2. Regions
| Code | Azure region |
|---|---|
| sea | southeastasia |

## 3. Exceptions
- Global resources (for example action groups) use `--location global` and carry no region code.
- Storage accounts: lowercase letters and digits only, 3-24 characters, no hyphens: `st<workload><env><region><nnn>`.
- Cloud Shell resource group and storage account keep their original names (not renamed), but are tagged.

## 4. Required tags
| Key | Purpose | Allowed values |
|---|---|---|
| owner | Accountable person | name or alias |
| environment | Lifecycle | dev, test, prod |
| project | Workload | free text, lowercase |
| costcenter | Cost attribution | e.g. personal |
| expiry | Cleanup date | YYYY-MM-DD or none |

Rules: keys lowercase, no spaces; all five on every resource group; non-permanent lab resources get a real expiry date.

## 5. Enforcement (planned)
- Day 4: Azure Policy requires tags on resource groups and inherits them to resources.
- Day 5: resources created by script.

## 6. Change log
- v1.0: initial version.
