# =============================================================================
# Module EKS : control plane + managed node group
# =============================================================================

# ---------- Cluster (control plane géré par AWS) ----------
resource "aws_eks_cluster" "this" {
  name     = var.cluster_name
  version  = var.cluster_version
  role_arn = aws_iam_role.cluster.arn

  vpc_config {
    subnet_ids              = var.subnet_ids
    endpoint_public_access  = var.endpoint_public_access
    endpoint_private_access = true
    public_access_cidrs     = var.public_access_cidrs
  }

  # Gestion des accès par "access entries" (méthode recommandée)
  # + l'identité qui crée le cluster en devient automatiquement administrateur
  access_config {
    authentication_mode                         = "API_AND_CONFIG_MAP"
    bootstrap_cluster_creator_admin_permissions = true
  }

  tags = var.tags

  # Le rôle doit avoir sa policy AVANT la création du cluster
  depends_on = [aws_iam_role_policy_attachment.cluster_policy]
}

# ---------- Managed Node Group (les "workers") ----------
resource "aws_eks_node_group" "this" {
  cluster_name    = aws_eks_cluster.this.name
  node_group_name = "${var.cluster_name}-nodes"
  node_role_arn   = aws_iam_role.node.arn
  subnet_ids      = var.node_subnet_ids

  ami_type       = "AL2023_x86_64_STANDARD"
  instance_types = var.node_instance_types
  capacity_type  = var.node_capacity_type
  disk_size      = var.node_disk_size

  scaling_config {
    desired_size = var.node_desired_size
    min_size     = var.node_min_size
    max_size     = var.node_max_size
  }

  update_config {
    max_unavailable = 1 # mise à jour des nœuds un par un
  }

  labels = {
    role = "general"
  }

  tags = var.tags

  # Si un autoscaler modifie le nombre de nœuds, Terraform ne le remet pas à zéro
  lifecycle {
    ignore_changes = [scaling_config[0].desired_size]
  }

  depends_on = [aws_iam_role_policy_attachment.node_policies]
}
