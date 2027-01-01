# cache-blueprint

A [Krateo](https://krateo.io) blueprint for a small in-memory cache: Valkey (Redis protocol) for the applications of one namespace.

## What is this

**You get** one Valkey pod and a `ClusterIP` Service on port 6379. **You choose** the size (`small`, `medium`, `large`) and, if you want one, the
name of an existing Secret with a password. **Needed first:** nothing. **Deleting it** deletes the cache and what is in it; a restart empties it too.

Everything is created in the namespace of the order. Without a password, every application that can reach the Service can use the cache.

## Install

Register the chart with [chart/compositiondefinition.yaml](chart/compositiondefinition.yaml) and order a `Cache`, or install it with helm. Both ways are in
[docs/usage.md](docs/usage.md).

## Configure

Two values: `size` and `passwordSecret`. Their limits and defaults are in [docs/configuration.md](docs/configuration.md).

## Examples

[examples/basic](examples/basic/README.md): one cache in one namespace.

## Docs

- [docs/usage.md](docs/usage.md): install it
- [docs/configuration.md](docs/configuration.md): every value
- [docs/overview.md](docs/overview.md): what it renders and why
- [docs/release.md](docs/release.md): how to release

## Develop & release

```sh
helm unittest "$(hack/stamp.sh)"      # the chart's tests, on a copy with the version stamped
```

A release is a plain `X.Y.Z` tag on `main`; see [docs/release.md](docs/release.md).

Licensed under the Apache License 2.0.
