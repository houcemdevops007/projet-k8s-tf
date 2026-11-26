# Pas de variables possibles dans ce bloc : valeurs écrites en dur.
# Le bucket doit exister AVANT le "terraform init".
terraform {
  backend "s3" {
    bucket       = "formation-houcem-bucket"
    key          = "projet-k8s-tf/prod/terraform.tfstate"
    region       = "eu-west-3"
    profile      = "forma"
    encrypt      = true
    use_lockfile = true
  }
}
