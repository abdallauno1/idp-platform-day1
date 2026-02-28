#!/usr/bin/env bash
set -euo pipefail

CTX="k3d-idp-mgmt"

echo "[1/4] Creating argocd namespace..."
kubectl --context "$CTX" create namespace argocd --dry-run=client -o yaml | kubectl --context "$CTX" apply -f -

echo "[2/4] Installing Argo CD (official manifests)..."
kubectl --context "$CTX" apply -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml

echo "[3/4] Waiting for Argo CD server..."
kubectl --context "$CTX" -n argocd rollout status deploy/argocd-server --timeout=300s

echo "[4/4] Done. Get password with docs/runbooks/argocd.md"
