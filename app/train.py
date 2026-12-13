"""Train a small classifier and persist it as model.joblib.

Kept deliberately simple: the point of this repository is the deployment
pipeline around the model, not the model itself.
"""
from __future__ import annotations

import joblib
from sklearn.datasets import load_iris
from sklearn.linear_model import LogisticRegression


def main() -> None:
    X, y = load_iris(return_X_y=True)
    clf = LogisticRegression(max_iter=200).fit(X, y)
    joblib.dump(clf, "model.joblib")
    print("saved model.joblib")


if __name__ == "__main__":
    main()
