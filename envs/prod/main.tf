locals {
  name         = "${var.project}-${var.env}" # ex : houcem-dev
  cluster_name = "${local.name}-eks"         # ex : houcem-dev-eks

  tags = {
    Project     = var.project
    Environment = var.env
    Owner       = var.owner
    ManagedBy   = "terraform"
  }
}

# ---------- Réseau ----------
module "vpc" {
  source = "../../modules/vpc"

  name         = local.name
  cluster_name = local.cluster_name
  vpc_cidr     = var.vpc_cidr
  az_count     = 2
  tags         = local.tags
}

# ---------- Cluster EKS ----------
module "eks" {
  source = "../../modules/eks"

  cluster_name    = local.cluster_name
  cluster_version = var.cluster_version

  # control plane : sous-réseaux publics + privés
  subnet_ids = concat(module.vpc.public_subnet_ids, module.vpc.private_subnet_ids)
  # nœuds : uniquement dans les sous-réseaux privés
  node_subnet_ids = module.vpc.private_subnet_ids

  public_access_cidrs = var.api_allowed_cidrs

  node_instance_types = var.node_instance_types
  node_capacity_type  = var.node_capacity_type
  node_desired_size   = var.node_desired_size
  node_min_size       = var.node_min_size
  node_max_size       = var.node_max_size

  tags = local.tags
}
