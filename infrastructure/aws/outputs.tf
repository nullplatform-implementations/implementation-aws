output "private_zone_id" {
  description = "The private hosted zone ID"
  value       = module.dns.private_zone_id
}

output "public_zone_id" {
  description = "The public hosted zone ID"
  value       = module.dns.public_zone_id
}

output "cluster_name" {
  description = "The EKS cluster name"
  value       = module.eks.eks_cluster_name
}

output "domain_name" {
  description = "The domain name for applications"
  value       = local.domain_name
}


output "vpc_id" {
  description = "The VPC id where the infrastructure is hosted"
  value       = module.vpc.vpc_id
}

output "vpc_subnets_ids" {
  description = "The VPC subnets ids"
  value       = module.vpc.private_subnets
}

output "vpc_security_groups_ids" {
  description = "The VPC security group IDs"
  value       = module.vpc.security_group_ids
}

output "ecr_application_role_arn" {
  description = "IAM role ARN consumed by nullplatform/asset/ecr for application image pulls"
  value       = module.ecr_iam.application_role_arn
}

output "ci_build_workflow_role_arn" {
  description = "ARN of the IAM role CI pipelines assume with their OIDC token to push assets; consumed by nullplatform/asset/ecr as build_workflow_role_arn and by pipelines that call AWS directly (role-to-assume)"
  value       = module.ci_build_workflow_role.role_arn
}

output "lambda_assume_role_arn" {
  description = "ARN of the Lambda assume-role; consumed by nullplatform-bindings to publish the AWS IAM provider (selector \"lambda\")"
  value       = module.scope_requirements_lambda.permissions_role_arn
}

output "lambda_alb_arn" {
  description = "ARN of the public Lambda ALB (empty when install_alb=false)."
  value       = module.scope_requirements_lambda.lambda_alb_arn
}

output "lambda_alb_listener_arn" {
  description = "HTTPS listener ARN of the Lambda ALB; consumed by nullplatform-bindings to publish the aws-networking-configuration provider (load_balancer.public.listener_arn)."
  value       = module.scope_requirements_lambda.lambda_alb_listener_arn
}

output "k8s_assume_role_arn" {
  description = "ARN of the K8s assume-role; consumed by nullplatform-bindings to publish the AWS IAM provider (selector \"k8s\")"
  value       = module.scope_requirements_k8s.permissions_role_arn
}

output "static_files_assume_role_arn" {
  description = "ARN of the static-files assume-role; consumed by nullplatform-bindings to publish the AWS IAM provider (selector \"static-files\")"
  value       = module.scope_requirements_static_files.permissions_role_arn
}

output "mobile_store_assume_role_arn" {
  description = "ARN of the mobile-store assume-role; consumed by nullplatform-bindings to publish the AWS IAM provider (selector \"mobile-store\")"
  value       = module.scope_requirements_mobile_store.permissions_role_arn
}

output "sns_assume_role_arn" {
  description = "ARN of the aws-sns service assume-role; consumed by nullplatform-bindings to publish the AWS IAM provider (selector \"sns\")"
  value       = module.service_requirements_sns.permissions_role_arn
}

output "sqs_assume_role_arn" {
  description = "ARN of the aws-sqs service assume-role; consumed by nullplatform-bindings to publish the AWS IAM provider (selector \"sqs\")"
  value       = module.service_requirements_sqs.permissions_role_arn
}

output "valkey_assume_role_arn" {
  description = "ARN of the serverless-valkey service assume-role; consumed by nullplatform-bindings to publish the AWS IAM provider (selector \"valkey\")"
  value       = module.service_requirements_valkey.permissions_role_arn
}

output "s3_assume_role_arn" {
  description = "ARN of the aws-s3-bucket service assume-role; consumed by nullplatform-bindings to publish the AWS IAM provider (selector \"s3\")"
  value       = module.service_requirements_s3.permissions_role_arn
}

output "dynamodb_assume_role_arn" {
  description = "ARN of the aws-dynamodb service assume-role; consumed by nullplatform-bindings to publish the AWS IAM provider (selector \"dynamodb\")"
  value       = module.service_requirements_dynamodb.permissions_role_arn
}

output "rds_server_assume_role_arn" {
  description = "ARN of the rds-postgres-server service assume-role; consumed by nullplatform-bindings to publish the AWS IAM provider (selector \"rds-postgres-server\")"
  value       = module.service_requirements_rds_server.permissions_role_arn
}

output "rds_db_assume_role_arn" {
  description = "ARN of the rds-postgres-db service assume-role; consumed by nullplatform-bindings to publish the AWS IAM provider (selector \"rds-postgres-db\")"
  value       = module.service_requirements_rds_db.permissions_role_arn
}



output "iam_role_arn" {
  description = "ARN of the Parameter Store IAM role. Wire this into the identity-access-control provider's iam_role_arns.arns[] with selector=\"parameter_store\". Empty when iam_role.enable=false."
  value       = module.parameter_store_requirements.iam_role_arn
}

output "secret_manager_iam_role_arn" {
  description = "ARN of the Secrets Manager IAM role. Wire this into the identity-access-control provider's iam_role_arns.arns[] with selector=\"secret_manager\". Empty when secrets_manager_iam_role.enable=false."
  value       = module.secrets_manager_requirements.iam_role_arn
}


output "voltmx_foundry_app_assume_role_arn" {
  description = "ARN of the voltmx-foundry-app assume-role; consumed by nullplatform-bindings to publish the AWS IAM provider (selector \"voltmx-foundry-app\")"
  value       = module.scope_requirements_voltmx_foundry_app.permissions_role_arn
}

output "aurora_postgres_server_assume_role_arn" {
  description = "ARN of the aurora-postgres-server service assume-role; consumed by nullplatform-bindings to publish the AWS IAM provider (selector \"aurora-postgres-server\")"
  value       = module.service_requirements_aurora_postgres_server.permissions_role_arn
}

output "aurora_postgres_db_assume_role_arn" {
  description = "ARN of the aurora-postgres-db service assume-role; consumed by nullplatform-bindings to publish the AWS IAM provider (selector \"aurora-postgres-db\")"
  value       = module.service_requirements_aurora_postgres_db.permissions_role_arn
}

output "rds_sqlserver_server_assume_role_arn" {
  description = "ARN of the rds-sqlserver-server service assume-role; consumed by nullplatform-bindings to publish the AWS IAM provider (selector \"rds-sqlserver-server\")"
  value       = module.service_requirements_rds_sqlserver_server.permissions_role_arn
}

output "rds_sqlserver_db_assume_role_arn" {
  description = "ARN of the rds-sqlserver-db service assume-role; consumed by nullplatform-bindings to publish the AWS IAM provider (selector \"rds-sqlserver-db\")"
  value       = module.service_requirements_rds_sqlserver_db.permissions_role_arn
}

output "documentdb_cluster_assume_role_arn" {
  description = "ARN of the documentdb-cluster service assume-role; consumed by nullplatform-bindings to publish the AWS IAM provider (selector \"documentdb-cluster\")"
  value       = module.service_requirements_documentdb_cluster.permissions_role_arn
}

output "documentdb_database_assume_role_arn" {
  description = "ARN of the documentdb-database service assume-role; consumed by nullplatform-bindings to publish the AWS IAM provider (selector \"documentdb-database\")"
  value       = module.service_requirements_documentdb_database.permissions_role_arn
}

output "worker_images_registry" {
  description = "Registry host of this installation's worker images (private ECR); the nullplatform layer pins packages to images under it"
  value       = "${data.aws_caller_identity.current.account_id}.dkr.ecr.${var.aws_region}.amazonaws.com"
}
