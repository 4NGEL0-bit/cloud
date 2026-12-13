"""API tests. Run `python train.py` first so the model is present."""
from fastapi.testclient import TestClient

import app as appmod

client = TestClient(appmod.app)


def test_healthz():
    r = client.get("/healthz")
    assert r.status_code == 200
    assert r.json()["status"] == "ok"


def test_predict():
    r = client.post("/predict", json=[5.1, 3.5, 1.4, 0.2])
    assert r.status_code == 200
    assert "prediction" in r.json()
    assert isinstance(r.json()["prediction"], int)
