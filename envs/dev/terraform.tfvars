region      = "eu-west-3"
aws_profile = "forma"

project = "houcem"
env     = "dev"
owner   = "houcem"

vpc_cidr = "10.0.0.0/16"

# Vérifier les versions disponibles :
#   aws eks describe-cluster-versions --region eu-west-3 --profile forma \
#     --query 'clusterVersions[].clusterVersion'
cluster_version = "1.35"

# dev : petit et économique
node_instance_types = ["t3.medium"]
node_capacity_type  = "ON_DEMAND"
node_desired_size   = 2
node_min_size       = 1
node_max_size       = 3

# Mettre ton IP publique (curl ifconfig.me) pour restreindre l'accès à l'API
api_allowed_cidrs = ["0.0.0.0/0"]
