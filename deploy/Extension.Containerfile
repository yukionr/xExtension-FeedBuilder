FROM alpine:3.22.8@sha256:9db2934886712d877c932e07249c75a59e6ca27adfbccc05261987a17bef2d63
COPY xExtension-FeedBuilder /bundle
ARG SOURCE_REVISION
RUN test -n "$SOURCE_REVISION" && printf '%s\n' "$SOURCE_REVISION" > /bundle/.source-commit
LABEL org.opencontainers.image.revision=$SOURCE_REVISION
CMD ["sh", "-ec", "cp -a /bundle/. /extension/"]
