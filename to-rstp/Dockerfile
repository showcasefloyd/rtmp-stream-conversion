FROM dsbu-docker-jenkins.ha-us.dso.thermofisher.net/node:12.20-alpine3.12
# Add extra tools for browser testing + the Jar building step + post-build update
RUN apk add --no-cache \
    chromium \
    zip \
    curl \
    python3 \
    perl \
    openjdk11

## Add JFrog CLI
RUN cd /usr/bin && \
    curl -fL https://getcli.jfrog.io | sh -s v2 && \
    chmod +x ./jfrog


# Add Chrome as a user
RUN addgroup -S chromium &&\
    adduser -S -g chromium chromium &&\
    mkdir /app &&\
    chown -R chromium:chromium /app

# Run Chrome as non-privileged
USER chromium
WORKDIR /app

ENV CHROME_BIN=/usr/bin/chromium-browser \
    CHROME_PATH=/usr/lib/chromium/

