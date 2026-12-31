---
type: Architecture
title: cache-blueprint architecture
description: What the cache chart renders and why.
resource: cache
tags:
  - krateo
  - cache
timestamp: 2026-12-31T00:00:00+00:00
---
# Architecture

The chart (`chart/`, name `cache`) renders two objects, both in the release namespace:

| object | name | what it is |
|---|---|---|
| Deployment | `<release>` | one Valkey container on port 6379 |
| Service | `<release>` | `ClusterIP`, port 6379 |

- **One pod.** Two caches behind one address would hold different data, so there is one and it is replaced, never doubled.
- **Memory only.** Nothing is written to a volume: a restart empties the cache. When the memory of the chosen size is full, the entries used
  longest ago are dropped.
- **The container** runs as a fixed non-root user with a read-only root filesystem, no capabilities and no service account token.
- **The password** is optional and comes from a Secret that already exists in the namespace. The chart creates no Secret.
- No cluster-scoped object and nothing in another namespace.
