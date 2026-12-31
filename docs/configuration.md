---
type: Configuration
title: cache configuration
description: Every value of the cache blueprint with its limits and default. The schema is closed.
resource: cache
tags:
  - krateo
  - cache
timestamp: 2026-12-31T00:00:00+00:00
---
# Configuration

| value | default | limits |
|---|---|---|
| `size` | `small` | `small` (64 MiB of data), `medium` (256 MiB), `large` (1 GiB) |
| `passwordSecret` | empty | name of a Secret in the same namespace with the key `password`; the password may not contain a double quote or a backslash |
| `global` | - | injected by Krateo |

The image isn't a value: the chart always runs the Valkey it was released with (9.2.2, alpine), by digest.

Without a password, every application that can reach the Service can read and change what is in the cache. Set one if other people's
applications can reach the namespace.

A changed password in the Secret is taken at the next start of the pod.
