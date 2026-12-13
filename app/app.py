"""Model-serving API for the multi-cloud deployment.

Loads a trained scikit-learn model and serves predictions over HTTP.
Exposes /healthz for Kubernetes probes and /metrics for Prometheus.
"""
from __future__ import annotations

import os

import joblib
from fastapi import FastAPI, HTTPException
from prometheus_client import Counter, make_asgi_app

MODEL_PATH = os.getenv("MODEL_PATH", "model.joblib")

app = FastAPI(title="model-serve", version="1.0.0")
app.mount("/metrics", make_asgi_app())

PREDICTIONS = Counter("predictions", "Total prediction requests served")

try:
    model = joblib.load(MODEL_PATH)
except FileNotFoundError:
    model = None


@app.get("/healthz")
def healthz():
    """Liveness/readiness probe target."""
    return {"status": "ok", "model_loaded": model is not None}


@app.post("/predict")
def predict(features: list[float]):
    """Return the model's class prediction for one feature vector."""
    if model is None:
        raise HTTPException(status_code=503, detail="model not loaded")
    PREDICTIONS.inc()
    prediction = model.predict([features])[0]
    return {"prediction": int(prediction)}
