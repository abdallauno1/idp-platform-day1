# Backstage Runbook (Day 1)

## Install
Script: `scripts/03-install-backstage.sh`

## Port-forward
```bash
kubectl --context k3d-idp-mgmt -n backstage port-forward svc/backstage 7007:7007
```

## Catalog
Catalog entity examples live in:
- `backstage/catalog/`

TechDocs example:
- `backstage/techdocs/`
