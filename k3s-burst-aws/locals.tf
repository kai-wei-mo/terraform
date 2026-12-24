locals {
  aws_region = "us-east-1"
  name       = "k3s-burst-aws"
  max_nodes  = 2

  # m7i-flex rather than t3: no surplus CPU credit charges under sustained load.
  # Must be listed in cluster-autoscaler's static ec2_instance_types.go.
  instance_type = "m7i-flex.large"
  disk_gb       = 30

  # What a pod can really request on an empty node. Without these, the autoscaler assumes the
  # full 8 GiB and boots nodes for pods that then do not fit. Change with instance_type and disk_gb.
  allocatable = {
    memory            = "7500Mi"
    ephemeral-storage = "24Gi"
  }

  # Keep equal to the server version (kubectl get nodes). An agent must never be newer than the server.
  k3s_version       = "v1.33.6+k3s1"
  k3s_server_url    = "https://100.112.46.91:16443"
  tailscale_version = "1.106.4"

  capacity_type_key = "chaewon.io/capacity-type"
  capacity_type     = "ec2"

  ssm_prefix = "/${local.name}"
}
