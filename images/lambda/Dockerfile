# syntax=docker/dockerfile:1
#
# Lambda worker image of this installation: nullplatform's published
# scopes/lambda image with the networking steps of scopes-networking (ALB
# listener rule + Route53 record) baked in. The published image ships the
# scope alone; without these steps a function deploys with no domain.
#
# Every input is pinned here: the base image by tag AND digest, the override
# by release tag. Bump them together with a release of this repository.
ARG BASE_IMAGE=public.ecr.aws/nullplatform/scopes/lambda
ARG BASE_VERSION=v0.14.0@sha256:889f46fcd97c97dff6bcfb8a311d7ecbcffc9ee92d08ca8e13ad877a70fa2d49
ARG NETWORKING_VERSION=v0.1.0

FROM public.ecr.aws/docker/library/alpine:3.20 AS overrides
ARG NETWORKING_VERSION
RUN set -eux; \
    mkdir -p /overrides/networking; \
    wget -qO- "https://github.com/nullplatform/scopes-networking/archive/refs/tags/${NETWORKING_VERSION}.tar.gz" \
      | tar -xzC /overrides/networking --strip-components=2 "scopes-networking-${NETWORKING_VERSION#v}/lambda"; \
    test -f /overrides/networking/scope/workflows/create.yaml

FROM ${BASE_IMAGE}:${BASE_VERSION}
COPY --from=overrides --chown=10001:10001 /overrides /app/overrides

ARG VERSION=0.0.0
ENV NP_PACKAGE_NAME=aws-lambda \
    NP_PACKAGE_VERSION=${VERSION} \
    NP_OVERRIDES_PATH=/app/overrides/networking

HEALTHCHECK CMD ["true"]
USER 10001:10001
