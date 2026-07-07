ARG PHOENIX_BASE_IMAGE=ghcr.io/psiace/phoenix:mysql

FROM ${PHOENIX_BASE_IMAGE}

LABEL org.opencontainers.image.title="AgentSeek Phoenix"
LABEL org.opencontainers.image.description="Phoenix distribution configured for OceanBase seekdb-backed local AI observability"
LABEL org.opencontainers.image.source="https://github.com/agentseek-ai/agentseek-phoenix"
LABEL org.opencontainers.image.vendor="AgentSeek"
LABEL org.opencontainers.image.licenses="See NOTICE"
