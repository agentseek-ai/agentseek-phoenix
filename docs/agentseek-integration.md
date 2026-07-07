# AgentSeek Integration

AgentSeek templates export OpenTelemetry spans to Phoenix from inside the app
container. AgentSeek Phoenix keeps the same service names and environment
contract so generated projects can migrate by changing only the image name.

## Compose Contract

```yaml
phoenix:
  image: ghcr.io/agentseek-ai/agentseek-phoenix:<version>
  depends_on:
    seekdb:
      condition: service_healthy
  environment:
    PHOENIX_SQL_DATABASE_URL: mysql://root@seekdb:2881/phoenix
```

The `seekdb` service runs OceanBase seekdb:

```yaml
seekdb:
  image: quay.io/oceanbase/seekdb:latest
```

## Agent Runtime Contract

Generated AgentSeek applications should keep exporting spans to:

```text
AGENTSEEK_OTEL_EXPORTER_OTLP_TRACES_ENDPOINT=http://phoenix:6006/v1/traces
```

For non-compose local runs, use:

```text
AGENTSEEK_OTEL_EXPORTER_OTLP_TRACES_ENDPOINT=http://127.0.0.1:6006/v1/traces
```

## Template Migration

Existing generated projects using the current image can migrate from:

```text
ghcr.io/psiace/phoenix:mysql
```

to:

```text
ghcr.io/agentseek-ai/agentseek-phoenix:<version>
```

No data volume or SQL URL change is expected for the first migration release.
