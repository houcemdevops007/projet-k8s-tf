variable "cluster_name" {
  description = "Nom du cluster EKS"
  type        = string
}

variable "cluster_version" {
  description = "Version de Kubernetes (vérifier les versions disponibles : aws eks describe-cluster-versions)"
  type        = string
}

variable "subnet_ids" {
  description = "Sous-réseaux du control plane (publics + privés, au moins 2 AZ)"
  type        = list(string)
}

variable "node_subnet_ids" {
  description = "Sous-réseaux des nœuds (privés)"
  type        = list(string)
}

variable "endpoint_public_access" {
  description = "API Kubernetes accessible depuis Internet (pratique pour un TP)"
  type        = bool
  default     = true
}

variable "public_access_cidrs" {
  description = "Plages d'IP autorisées à joindre l'API Kubernetes"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "node_instance_types" {
  description = "Types d'instances des nœuds"
  type        = list(string)
  default     = ["t3.medium"]
}

variable "node_capacity_type" {
  description = "ON_DEMAND ou SPOT"
  type        = string
  default     = "ON_DEMAND"
}

variable "node_desired_size" {
  type    = number
  default = 2
}

variable "node_min_size" {
  type    = number
  default = 1
}

variable "node_max_size" {
  type    = number
  default = 3
}

variable "node_disk_size" {
  description = "Taille du disque des nœuds (Go)"
  type        = number
  default     = 20
}

variable "tags" {
  type    = map(string)
  default = {}
}
