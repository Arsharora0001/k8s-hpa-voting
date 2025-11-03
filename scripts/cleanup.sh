#!/usr/bin/env bash
set -euo pipefail
kubectl delete -f k8s/ingress.yaml --ignore-not-found
kubectl delete -f k8s/hpa.yaml --ignore-not-found
kubectl delete -f k8s/worker.yaml --ignore-not-found
kubectl delete -f k8s/result.yaml --ignore-not-found
kubectl delete -f k8s/vote.yaml --ignore-not-found
kubectl delete -f k8s/db.yaml --ignore-not-found
kubectl delete -f k8s/redis.yaml --ignore-not-found
kubectl delete -f k8s/namespace.yaml --ignore-not-found
