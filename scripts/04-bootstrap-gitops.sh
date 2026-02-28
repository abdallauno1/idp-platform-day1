#!/usr/bin/env bash
set -euo pipefail


REPO_URL="${REPO_URL:-https://github.com/abdallauno1/idp-platform-day1.git}"
REVISION="${REVISION:-main}"

CTX="k3d-idp-mgmt"

echo "[1/3] Applying App-of-Apps bootstrap..."
cat <<EOF | kubectl --context "$CTX" apply -f -
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: idp-app-of-apps
  namespace: argocd
spec:
  project: default
  source:
    repoURL: ${REPO_URL}
    targetRevision: ${REVISION}
    path: gitops/app-of-apps
  destination:
    server: https://kubernetes.default.svc
    namespace: argocd
  syncPolicy:
    automated:
      prune: true
      selfHeal: true
EOF

echo "[2/3] Tip: Set REPO_URL to your GitHub repo before running."
echo "[3/3] Done."
