---
type: Example
title: Basic cache example
description: A small Cache composition.
resource: cache
tags:
  - krateo
  - cache
timestamp: 2026-12-31T00:00:00+00:00
---
# Basic example

```sh
kubectl create namespace my-team
kubectl apply -f composition.yaml
kubectl -n my-team get caches.composition.krateo.io
```

Replace `v0-1-0` with the served version of the release you installed.
