# Upstream Tracking

AgentSeek Phoenix tracks Phoenix upstream while keeping AgentSeek-specific
OceanBase seekdb integration changes small and auditable.

## Upstream Source

- Upstream repository: `https://github.com/Arize-ai/phoenix`
- Upstream product: Phoenix
- Distribution repository: `https://github.com/agentseek-ai/agentseek-phoenix`
- Storage target: OceanBase seekdb

## Current Migration Base

The initial migration base is the existing Phoenix MySQL port image:

```text
ghcr.io/psiace/phoenix:mysql
```

The next migration step is to audit that image against Phoenix upstream and
convert any required deltas into a small patch queue under `patches/`.

## Compatibility Contract

AgentSeek templates depend on this runtime contract:

```text
PHOENIX_SQL_DATABASE_URL=mysql://root@seekdb:2881/phoenix
AGENTSEEK_OTEL_EXPORTER_OTLP_TRACES_ENDPOINT=http://phoenix:6006/v1/traces
```

The distribution should keep this contract stable across image updates.

## Sync Rule

Every upstream Phoenix version bump must pass:

- Docker image build.
- Phoenix HTTP health check on port `6006`.
- OceanBase seekdb health check on port `2881`.
- SQL connectivity through `PHOENIX_SQL_DATABASE_URL`.
- AgentSeek template compatibility smoke test before promotion.
