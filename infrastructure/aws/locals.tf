locals {
  cluster_name = "${var.organization_slug}-cluster"
  domain_name  = "${var.organization_slug}.nullapps.io"

  agent_role_arn = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/nullplatform-aws-services-cluster-agent-role"

  # What carries the HTTP traffic and metrics of Containers scopes (scopes
  # v1.21.0+): "istio" runs one container per pod, no nginx traffic-manager
  # sidecar, and the metrics come from the gateway access log (module.base
  # logging_istio_access_logs_enabled + module.istio gateway_access_log_enabled).
  # "nginx" brings the sidecar back. Applies to every Containers scope on its
  # next deploy; there is no scope-configurations provider here to pick it per
  # dimension.
  containers_traffic_proxy = "istio"
}
