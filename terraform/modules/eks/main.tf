module "eks" {
  source          = "terraform-aws-modules/eks/aws"
  cluster_name    = "${var.env}-eks"
  cluster_version = "1.30"
  vpc_id          = var.vpc_id
  subnet_ids      = var.subnet_ids

  cluster_iam_role_name = var.cluster_role_name
  cluster_enabled_log_types = ["api", "audit", "authenticator"]

  node_groups = {
    default = {
      desired_capacity = 2
      max_capacity     = 3
      min_capacity     = 1

      instance_types = ["t3.medium"]
      iam_role_arn   = var.node_role_arn
    }
  }

  tags = {
    Environment = var.env
  }
}
