# Cloud &amp; Infrastructure

A complete, hands-on cloud project: a containerized machine-learning model
served on Kubernetes across more than one cloud — self-healing, autoscaling,
and shipped through an automated DevSecOps pipeline. The repository ships both
the **runnable source** and an **interactive showcase** of the concepts behind it.

## Showcase (open in a browser)

| Page | What it is |
| --- | --- |
| `index.html` | **Course** — interactive cloud-architecture course (service & deployment models, virtualization, networking, storage, security, scaling, resilience), an **Operations** section (day-2: health checks, deploys/rollback, incident response, scaling, security), and a quiz |
| `project.html` | **Project** — the build, phase by phase, with live demos (K8s self-heal, CI/CD pipeline, autoscaling), and a **Reproduce** section that walks through building it from zero |

## Source layout

```
app/        FastAPI model server, training script, Dockerfile, tests
k8s/        Kubernetes manifests: deployment, service, hpa, ingress
infra/      Terraform: one module provisions a cluster on GCP or AWS
.github/    CI/CD pipeline (build → scan → test → push → deploy)
```

## Quickstart (local)

```bash
cd app
pip install -r requirements.txt
python train.py                 # produces model.joblib
uvicorn app:app --port 8080
curl localhost:8080/healthz
curl -X POST localhost:8080/predict \
  -H "Content-Type: application/json" -d "[5.1,3.5,1.4,0.2]"
```

## Container

```bash
docker build -t model-serve:1.0.0 app/
docker run -p 8080:8080 model-serve:1.0.0
```

## Provision &amp; deploy

```bash
cd infra
terraform init
terraform apply -var="cloud=gcp" -var="region=europe-west1" -var="gcp_project=<id>"
# AWS also needs: -var="eks_role_arn=..." -var="node_role_arn=..." -var='subnet_ids=["..."]'

kubectl apply -f ../k8s/
```

The full walkthrough is the **Reproduce** section of `project.html`; day-2 operations are the **Operations** section of `index.html`.

---

G.M.I
