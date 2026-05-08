FROM alpine:3.20
RUN apk add --no-cache bash jq
WORKDIR /app
COPY README.md .
CMD ["bash","-lc","jq -n ."]
