# Worker images

This installation runs two scopes on worker images of its own, built from
nullplatform's published images plus the scope overrides of the services it
runs. A worker runs exactly the image its package revision pins; nothing is
fetched or mounted when a pod starts.

| Image | Base | Baked in | Scope type it backs |
| --- | --- | --- | --- |
| `scopes/containers` | `public.ecr.aws/nullplatform/scopes/containers` | `container-scope-override` of the Endpoint Exposer and of the Path Router (re-point their HTTPRoutes after each deploy) | `Containers` (registered copy, package `containers`) |
| `scopes/lambda` | `public.ecr.aws/nullplatform/scopes/lambda` | `lambda` overlay of scopes-networking (ALB listener rule + Route53 record) | `AWS Lambda` (registered copy, package `aws-lambda`) |

The global packages `np-containers` and `np-containers-on-premise` stay
installed as published, with no override, to validate nullplatform's releases.

## Where the versions live

Every input is pinned in the Dockerfile (`images/<image>/Dockerfile`): the
base image by tag and digest, each override by release tag. A release of this
repository (tag `vX.Y.Z`) builds both images at that commit and registers them
as `oci_image` artifacts of the organization, by digest, tagged with the
release. The nullplatform layer pins a package revision to that tag:

```hcl
# nullplatform/terraform.tfvars
worker_images_registry = "<account>.dkr.ecr.us-east-1.amazonaws.com"
worker_images_tag      = "v1.0.0"
```

and `package_version` of `containers_definition` / `aws_lambda_definition` in
`nullplatform/locals.tf` moves with it. Applying the layer publishes the new
revision; scopes take it on their next rollout.

## Releasing a change

1. Bump the version you need in the Dockerfile (base, exposer, path router,
   networking). Bump the base and its digest together:
   `docker buildx imagetools inspect public.ecr.aws/nullplatform/scopes/containers:vX.Y.Z`
   prints the digest.
2. Tag the repository (`vX.Y.Z`) and push the tag. `publish-images.yml` builds
   both images (amd64 and arm64), pushes them to the account's ECR and
   registers the artifacts. An already-pushed tag can be published again from
   the Actions tab with `existing_tag`.
3. Set `worker_images_tag` and the package versions in the nullplatform layer,
   apply, and roll the scopes out.

## What the workflow needs

| Setting | Value |
| --- | --- |
| secret `AWS_ROLE_ARN_ECR_PUSH` | output `ci_build_workflow_role_arn` of `infrastructure/aws` (trusts this GitHub organization through OIDC; can push to any repository of the account) |
| secret `NP_API_KEY` | an API key of the organization allowed to create artifacts |
| variable `NP_ARTIFACT_NRN` | the `nrn` the nullplatform layer publishes under (`organization=...:account=...`) |

The ECR repositories (`scopes/containers`, `scopes/lambda`) are created by
`infrastructure/aws` with immutable tags.

## Why not a patch on the agent

The agent's `worker.patches` can mount an override into the pod with an init
container that downloads it at start. That makes the pod run something its
package revision does not describe, depends on the network at every start,
and silently replaces any `NP_OVERRIDES_PATH` the image already carries. This
repository used it for the three overrides above until the images here
replaced it. Patches remain for the worker's environment and placement only.
