#!/usr/bin/env bash
set -euo pipefail

CTX="k3d-idp-mgmt"
NS="backstage"

echo "[1/4] Adding Backstage Helm repo..."
helm repo add backstage https://backstage.github.io/charts
helm repo update

echo "[2/4] Creating namespace..."
kubectl --context "$CTX" create namespace "$NS" --dry-run=client -o yaml | kubectl --context "$CTX" apply -f -

echo "[3/4] Installing Backstage..."
helm upgrade --install backstage backstage/backstage \
  --kube-context "$CTX" \
  --namespace "$NS" \
  -f ../clusters/mgmt/backstage/values.yaml

echo "[4/4] Done. Port-forward with docs/runbooks/backstage.md"
