# Enterprise Internal Developer Platform (IDP) – Day 1
**Author:** Abdalla Mady — DevOps Engineer

## What you build (Day 1)
A minimal but production-minded **Internal Developer Platform** baseline:
- **Backstage** Developer Portal (Software Catalog + TechDocs)
- **Argo CD** GitOps control plane (app-of-apps pattern)
- A **sample service** registered in Backstage and deployed via GitOps

> Day 2 will add Golden Path scaffolder templates + CI.
> Day 3 will add multi-tenancy + governance guardrails (Kyverno/RBAC/quotas).

---

## Architecture (Day 1)
See:
- `diagrams/day1-architecture.mmd` (Mermaid source)
- `diagrams/day1-architecture.png` (exported image)

---

## Quickstart (local demo with k3d)
### Prereqs
- Docker
- kubectl
- k3d
- helm
- argocd CLI (optional but helpful)

### 1) Create clusters
```bash
cd scripts
./01-create-clusters.sh
```

This creates:
- `idp-mgmt` (management cluster)
- `idp-dev` (workload cluster for Day 1 demo)

### 2) Install Argo CD on mgmt cluster
```bash
./02-install-argocd.sh
```

### 3) Install Backstage on mgmt cluster (Helm)
```bash
./03-install-backstage.sh
```

### 4) Bootstrap GitOps (App-of-Apps)
```bash
./04-bootstrap-gitops.sh
```

### 5) Access UIs
Argo CD:
```bash
kubectl --context k3d-idp-mgmt -n argocd port-forward svc/argocd-server 8080:443
```
Backstage:
```bash
kubectl --context k3d-idp-mgmt -n backstage port-forward svc/backstage 7007:7007
```

Open:
- Argo CD: https://localhost:8080
- Backstage: http://localhost:7007

> Credentials / notes are in `docs/runbooks/`.

---

## Repo structure
- `clusters/mgmt/` – Argo CD + Backstage manifests/values
- `clusters/workloads/dev/` – example workload cluster config
- `gitops/` – app-of-apps + applications
- `backstage/` – catalog + TechDocs scaffolding
- `sample-service-fastapi/` – sample component deployed by Argo CD

---

## Day 1 Acceptance Criteria
- [ ] Backstage UI reachable
- [ ] Argo CD UI reachable
- [ ] Sample service deployed via Argo CD
- [ ] Sample service appears in Backstage catalog with TechDocs link

---

## Notes
This repository is meant to be **portfolio-ready**: clear structure, repeatable scripts, and clean documentation.
