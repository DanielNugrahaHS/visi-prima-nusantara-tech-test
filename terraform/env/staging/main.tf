module "vpc" {
  source                = "../../modules/vpc"
  env                   = "staging"
  vpc_cidr              = "10.0.0.0/16"
  private_subnet_a_cidr = "10.0.1.0/24"
  private_subnet_b_cidr = "10.0.2.0/24"
}

module "eks" {
  source             = "../../modules/eks"
  env                = "staging"
  vpc_id             = module.vpc.vpc_id
  subnet_ids         = [] 
  cluster_role_name  = "eks-iam-roles-EKSClusterRole"
  node_role_arn      = "eks-iam-roles-EKSNodeRole"
}

module "peering" {
  source      = "../../modules/peering"
  eks_vpc_id  = module.vpc.vpc_id
  rds_vpc_id  = ""
}
