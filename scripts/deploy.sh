#!/usr/bin/env bash
set -euo pipefail
NS=voting
kubectl apply -f k8s/namespace.yaml
kubectl apply -f k8s/redis.yaml
kubectl apply -f k8s/db.yaml
kubectl apply -f k8s/vote.yaml
kubectl apply -f k8s/result.yaml
kubectl apply -f k8s/worker.yaml
kubectl apply -f k8s/hpa.yaml
kubectl apply -f k8s/ingress.yaml
echo "Waiting for deployments in namespace ${NS}..."
kubectl -n "${NS}" rollout status deploy/redis
kubectl -n "${NS}" rollout status deploy/db
kubectl -n "${NS}" rollout status deploy/vote
kubectl -n "${NS}" rollout status deploy/result
kubectl -n "${NS}" rollout status deploy/worker
echo "Done. Check ingress:"
kubectl -n "${NS}" get ing -o wide
