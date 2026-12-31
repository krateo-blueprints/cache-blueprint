---
type: Usage
title: Using the cache blueprint
description: Installing the cache blueprint as a composition or with helm.
resource: cache
tags:
  - krateo
  - cache
timestamp: 2026-12-31T00:00:00+00:00
---
# Usage

Register `oci://ghcr.io/krateo-blueprints/charts/cache`, then create a `Cache`:

```yaml
apiVersion: composition.krateo.io/v0-1-0   # v<chart version, dots as dashes>
kind: Cache
metadata:
  name: sessions
  namespace: my-team
spec:
  size: small
```

Krateo adds a suffix to the name of the objects. Find the Service with
`kubectl -n my-team get service -l app.kubernetes.io/name=cache`; applications of the namespace connect to that name on port 6379 with any
Redis client.

With helm: `helm install sessions oci://ghcr.io/krateo-blueprints/charts/cache --version <version> --namespace my-team`.

Deleting the composition deletes the cache and what is in it.
