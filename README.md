# Cloud & Infrastructure

An interactive, **offline** module on the cloud-native stack — containers, infrastructure as code, orchestration, ML pipelines on Kubernetes, and a secured path from commit to production, portable across more than one cloud. Live demos run in the browser. No install, no server.

**→ Open [`index.html`](index.html)** for the full module.

---

## What's inside

### Live, interactive demos (pure JavaScript)

| Demo | What it does |
|------|--------------|
| **Kubernetes cluster** | A running cluster across two nodes: scale the deployment up and down, click a pod to kill it, and watch the controller **self-heal** back to the desired replica count. |
| **Pipelines** | Step-through **Kubeflow ML pipeline** (ingest → preprocess → train → evaluate → register → serve) and a secured **DevSecOps CI/CD pipeline** with security gates. |

### Topics

- **Docker** — images vs. containers, layers, and why containers beat VMs for density and start-up (with a sample `Dockerfile`).
- **Terraform (IaC)** — declaring infrastructure in version-controlled code; `plan` / `apply` / `destroy` (with a sample `main.tf`).
- **Kubernetes** — declarative orchestration, scheduling, scaling and self-healing.
- **Kubeflow** — reproducible machine-learning pipelines as containerised steps on the cluster.
- **Multi-cloud** — the same images, modules and manifests across **AWS, GCP and Oracle Cloud**.
- **Secured CI/CD** — commit → SAST (SonarQube) → build + SBOM → image scan (Trivy) → `terraform plan` + policy → rolling deploy.

---

## Running it

- **Easiest:** open [`index.html`](index.html) directly in any modern browser.
- Or serve the folder: `python3 -m http.server 8080`, then open `http://localhost:8080`.

Everything runs locally in the browser. The only external request is Google Fonts.

## License

MIT — see [LICENSE](LICENSE).

— G.M.I
