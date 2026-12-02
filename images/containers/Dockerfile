# syntax=docker/dockerfile:1
#
# Containers worker image of this installation: nullplatform's published
# scopes/containers image with the scope overrides of the services this
# installation runs baked in. The worker runs exactly this image; nothing is
# fetched or mounted when a pod starts.
#
#   - Endpoint Exposer: re-points the exposer's HTTPRoutes after each deploy
#     (services-endpoint-exposer/container-scope-override).
#   - Path Router: same for the router's routes
#     (services-path-router/container-scope-override).
#
# Every input is pinned here: the base image by tag AND digest (the digest is
# what is pulled, the tag is for readers), the overrides by release tag. Bump
# them together with a release of this repository, which rebuilds the image
# and registers it as an artifact the nullplatform layer pins by tag.
ARG BASE_IMAGE=public.ecr.aws/nullplatform/scopes/containers
ARG BASE_VERSION=v1.22.0@sha256:a78aa8280006cb0c3c41ffbcf7bb0afa20c7a7485fd9376af4f9440d8417d2c3
ARG EXPOSER_VERSION=v2.2.0
ARG PATH_ROUTER_VERSION=v0.5.1

# Build-time fetch of the overrides, at their release tags. Build time, not
# run time: the result is a layer of this image.
FROM public.ecr.aws/docker/library/alpine:3.20 AS overrides
ARG EXPOSER_VERSION
ARG PATH_ROUTER_VERSION
RUN set -eux; \
    mkdir -p /overrides/endpoint-exposer /overrides/path-router; \
    wget -qO- "https://github.com/nullplatform/services-endpoint-exposer/archive/refs/tags/${EXPOSER_VERSION}.tar.gz" \
      | tar -xzC /overrides/endpoint-exposer --strip-components=2 "services-endpoint-exposer-${EXPOSER_VERSION#v}/container-scope-override"; \
    wget -qO- "https://github.com/nullplatform/services-path-router/archive/refs/tags/${PATH_ROUTER_VERSION}.tar.gz" \
      | tar -xzC /overrides/path-router --strip-components=2 "services-path-router-${PATH_ROUTER_VERSION#v}/container-scope-override"; \
    test -f /overrides/endpoint-exposer/deployment/workflows/initial.yaml; \
    test -f /overrides/path-router/deployment/workflows/initial.yaml

FROM ${BASE_IMAGE}:${BASE_VERSION}
COPY --from=overrides --chown=10001:10001 /overrides /app/overrides

# worker-bridge passes each path as --overrides-path, in this order.
ARG VERSION=0.0.0
ENV NP_PACKAGE_NAME=containers \
    NP_PACKAGE_VERSION=${VERSION} \
    NP_OVERRIDES_PATH=/app/overrides/endpoint-exposer,/app/overrides/path-router

# A worker serves gRPC; there is no HTTP endpoint to probe.
HEALTHCHECK CMD ["true"]
USER 10001:10001
