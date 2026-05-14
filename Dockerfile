FROM alpine:3.20
RUN apk add --no-cache bash jq
WORKDIR /app
ENV LOG_LEVEL=info
COPY README.md .
CMD ["bash","-lc","jq -n ."]
