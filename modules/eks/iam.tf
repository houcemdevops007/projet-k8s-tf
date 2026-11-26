# =============================================================================
# Rôles IAM du cluster et des nœuds
# =============================================================================

# ---------- Rôle du control plane EKS ----------
resource "aws_iam_role" "cluster" {
  name = "${var.cluster_name}-cluster-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Principal = { Service = "eks.amazonaws.com" }
      Action    = ["sts:AssumeRole", "sts:TagSession"]
    }]
  })

  tags = var.tags
}

resource "aws_iam_role_policy_attachment" "cluster_policy" {
  role       = aws_iam_role.cluster.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"
}

# ---------- Rôle des nœuds (instances EC2 du node group) ----------
resource "aws_iam_role" "node" {
  name = "${var.cluster_name}-node-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Principal = { Service = "ec2.amazonaws.com" }
      Action    = "sts:AssumeRole"
    }]
  })

  tags = var.tags
}

# Les 3 policies obligatoires pour un nœud EKS
resource "aws_iam_role_policy_attachment" "node_policies" {
  for_each = toset([
    "arn:aws:iam::aws:policy/AmazonEKSWorkerNodePolicy",          # rejoindre le cluster
    "arn:aws:iam::aws:policy/AmazonEKS_CNI_Policy",               # réseau des pods (VPC CNI)
    "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly", # tirer les images ECR
  ])

  role       = aws_iam_role.node.name
  policy_arn = each.value
}
