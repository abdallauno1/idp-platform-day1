#!/usr/bin/env bash
set -euo pipefail

echo "[1/3] Creating k3d clusters..."
k3d cluster create idp-mgmt --agents 1 --servers 1 --k3s-arg "--disable=traefik@server:0"
k3d cluster create idp-dev  --agents 1 --servers 1 --k3s-arg "--disable=traefik@server:0"

echo "[2/3] Contexts:"
kubectl config get-contexts | grep k3d-idp || true

echo "[3/3] Done."
