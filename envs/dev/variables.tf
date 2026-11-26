variable "region" {
  type    = string
  default = "eu-west-3"
}

variable "aws_profile" {
  description = "Profil AWS CLI"
  type        = string
  default     = "forma"
}

variable "project" {
  type = string
}

variable "env" {
  type = string
}

variable "owner" {
  type = string
}

variable "vpc_cidr" {
  type = string
}

variable "cluster_version" {
  type = string
}

variable "node_instance_types" {
  type = list(string)
}

variable "node_capacity_type" {
  type    = string
  default = "ON_DEMAND"
}

variable "node_desired_size" {
  type = number
}

variable "node_min_size" {
  type = number
}

variable "node_max_size" {
  type = number
}

variable "api_allowed_cidrs" {
  description = "IP autorisées à joindre l'API Kubernetes (mettre ton IP/32)"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}
