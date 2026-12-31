---
type: API
title: cache API
description: The Cache CRD that core-provider generates from values.schema.json.
resource: cache
tags:
  - krateo
  - cache
timestamp: 2026-12-31T00:00:00+00:00
---
# API

| | |
|---|---|
| kind | `Cache` (plural `caches`) |
| group | `composition.krateo.io` |
| served version | `v<chart version, dots as dashes>` |
| scope | namespaced |

The fields of `spec` are the chart's values: see [configuration.md](configuration.md). An unknown field is refused.
