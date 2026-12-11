FROM mcr.microsoft.com/playwright:v1.65.2-noble@sha256:d25b33f3d4d72b7cdc149823ebe8ced8df5d9cd2ceb543cfc92e1bfac071d2e5
WORKDIR /app
COPY package.json package-lock.json ./
# Only Node and the locked dependencies are needed to serve render requests.
RUN npm ci --omit=dev --ignore-scripts --no-audit --no-fund \
    && npm cache clean --force \
    && rm /usr/bin/npm /usr/bin/npx \
    && rm -r /usr/lib/node_modules/npm
COPY renderer ./renderer
ARG SOURCE_REVISION
LABEL org.opencontainers.image.revision=$SOURCE_REVISION
USER pwuser
ENV BIND=127.0.0.1 PORT=3000
CMD ["node", "renderer/server.mjs"]
