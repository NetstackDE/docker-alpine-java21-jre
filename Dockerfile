
FROM alpine:3.24

LABEL org.opencontainers.image.authors="Netstack GmbH"
LABEL org.opencontainers.image.description="Alpine Linux with OpenJDK 25 Runtime"
LABEL org.opencontainers.image.source="https://github.com/NetstackDE/docker-alpine-java21-jre"

ENV JAVA_HOME=/usr/lib/jvm/java-17-openjdk
ENV PATH="${JAVA_HOME}/bin:${PATH}"

# Update OS packages and install Java runtime
RUN apk upgrade --no-cache && \
    apk add --no-cache \
      openjdk21-jre \
      ca-certificates \
      tzdata \
      bash \
      curl \
    && update-ca-certificates

# Create dedicated non-root runtime user
RUN addgroup -S -g 10001 appgroup && \
    adduser -S -D -H -u 10001 \
      -G appgroup -h /app appuser && \
    mkdir -p /app && \
    chown -R appuser:appgroup /app

WORKDIR /app

# Verify Java runtime
RUN java -version

# Run application without root privileges
USER appuser

CMD ["java", "-version"]
