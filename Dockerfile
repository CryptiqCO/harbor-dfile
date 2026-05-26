FROM alpine:3.20 AS base  # pinned for reproducible sidecar smoke
LABEL org.opencontainers.image.source="https://github.com/CryptiqCO/harbor-dfile"
RUN apk add --no-cache bash jq
WORKDIR /app
ENV LOG_LEVEL=info
COPY README.md .
COPY Makefile .
CMD ["bash","-lc","echo ready; jq -n ."]


