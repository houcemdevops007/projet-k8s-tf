# Projet EKS avec Terraform et modules

Déploiement d'un cluster **Amazon EKS** avec Terraform, découpé en **modules réutilisables** (VPC, EKS) et en **deux environnements** (dev, prod).

📘 **Guide pas à pas : [`docs/index.html`](docs/index.html)** (ouvrir dans un navigateur)

## Architecture

```
VPC (10.0.0.0/16 en dev, 10.1.0.0/16 en prod)
├── 2 sous-réseaux publics   → Internet Gateway, NAT Gateway, load balancers
├── 2 sous-réseaux privés    → nœuds EKS (managed node group)
└── Cluster EKS              → control plane géré par AWS
```

## Structure

```
.
├── modules/
│   ├── vpc/        # VPC, subnets, IGW, NAT, routes
│   └── eks/        # rôles IAM, cluster EKS, node group
├── envs/
│   ├── dev/        # 2 × t3.medium, state : projet-k8s-tf/dev/
│   └── prod/       # 3 × t3.large,  state : projet-k8s-tf/prod/
├── k8s/
│   └── demo-nginx.yaml
└── docs/
    └── index.html  # guide
```

## Démarrage rapide (dev)

```bash
cd envs/dev
terraform init
terraform plan
terraform apply                                   # ~15 minutes

$(terraform output -raw configure_kubectl)        # configure kubectl
kubectl get nodes

kubectl apply -f ../../k8s/demo-nginx.yaml
kubectl get svc demo-nginx                        # EXTERNAL-IP = URL du load balancer
```

## Nettoyage

```bash
kubectl delete -f ../../k8s/demo-nginx.yaml       # d'abord : supprime le load balancer
terraform destroy
```

> ⚠️ EKS est payant (control plane + nœuds + NAT Gateway). Pense au `destroy` après le TP.

## Prérequis

- Terraform ≥ 1.10, AWS CLI v2, kubectl
- Profil AWS CLI `forma`
- Bucket S3 `formation-houcem-bucket` existant (backend)
