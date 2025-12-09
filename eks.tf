module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 21.0"

 
  name               = "example"
  kubernetes_version = "1.33"

 
  endpoint_public_access = true
  

  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets
  control_plane_subnet_ids = module.vpc.intra_subnets
  addons = {
    vpc-cni={
        most-recent-version=true
    }
    kubeproxy={
        most-recent-version=true
    }
    coredns={
        most-recent-version=true
    }
  }

  eks_managed_node_groups={
    node_group={
        instance_types=["t3.micro"]
        min_size=1
        max_size=3
        desired_size=2
        capacity_type="SPOT"

    }
  } 
  

  tags = {
    Environment = local.env
    Terraform   = "true"
  }
}