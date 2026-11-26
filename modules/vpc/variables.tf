variable "name" {
  description = "Préfixe des ressources (ex: houcem-dev)"
  type        = string
}

variable "cluster_name" {
  description = "Nom du cluster EKS (utilisé dans les tags des sous-réseaux)"
  type        = string
}

variable "vpc_cidr" {
  description = "Plage d'adresses du VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "az_count" {
  description = "Nombre de zones de disponibilité (EKS en exige au moins 2)"
  type        = number
  default     = 2

  validation {
    condition     = var.az_count >= 2
    error_message = "EKS a besoin d'au moins 2 zones de disponibilité."
  }
}

variable "tags" {
  description = "Tags communs à toutes les ressources"
  type        = map(string)
  default     = {}
}
