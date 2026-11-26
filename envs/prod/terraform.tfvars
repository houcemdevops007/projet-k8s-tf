region      = "eu-west-3"
aws_profile = "forma"

project = "houcem"
env     = "prod"
owner   = "houcem"

# Plage différente de dev : permet un peering / une interconnexion plus tard
vpc_cidr = "10.1.0.0/16"

# Vérifier les versions disponibles :
#   aws eks describe-cluster-versions --region eu-west-3 --profile forma \
#     --query 'clusterVersions[].clusterVersion'
cluster_version = "1.35"

# prod : plus de nœuds, minimum 2 pour la haute disponibilité
node_instance_types = ["t3.large"]
node_capacity_type  = "ON_DEMAND"
node_desired_size   = 3
node_min_size       = 2
node_max_size       = 5

# En prod : restreindre à ton IP publique ou au VPN de l'entreprise
api_allowed_cidrs = ["0.0.0.0/0"]
