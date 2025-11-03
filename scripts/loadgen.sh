#!/usr/bin/env bash
set -euo pipefail
NS=voting
kubectl -n "${NS}" run loadgen --image=busybox --restart=Never -- \
  sh -c 'while true; do wget -q -O- http://vote; done'
echo "Watching HPA..."
kubectl -n "${NS}" get hpa -w
