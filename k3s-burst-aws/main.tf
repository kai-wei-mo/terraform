# --- Node role: read the join secrets, nothing else ---

resource "aws_iam_role" "node" {
  name = "${local.name}-node"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Principal = { Service = "ec2.amazonaws.com" }
      Action    = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_role_policy" "node" {
  name = "${local.name}-node"
  role = aws_iam_role.node.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Sid      = "ReadJoinSecrets"
      Effect   = "Allow"
      Action   = ["ssm:GetParameter"]
      Resource = "arn:aws:ssm:${local.aws_region}:${data.aws_caller_identity.current.account_id}:parameter${local.ssm_prefix}/*"
    }]
  })
}

resource "aws_iam_instance_profile" "node" {
  name = "${local.name}-node"
  role = aws_iam_role.node.name
}

# --- Nodes ---

resource "aws_security_group" "node" {
  name        = "${local.name}-node"
  description = "k3s burst nodes: no ingress, all cluster traffic uses Tailscale"
  vpc_id      = data.aws_vpc.default.id

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${local.name}-node"
  }
}

resource "aws_launch_template" "node" {
  name                   = local.name
  image_id               = data.aws_ami.ubuntu.id
  instance_type          = local.instance_type
  update_default_version = true

  user_data = base64encode(templatefile("${path.module}/user-data.sh.tftpl", {
    aws_region        = local.aws_region
    ssm_prefix        = local.ssm_prefix
    k3s_version       = local.k3s_version
    k3s_server_url    = local.k3s_server_url
    tailscale_version = local.tailscale_version
    capacity_type_key = local.capacity_type_key
    capacity_type     = local.capacity_type
  }))

  iam_instance_profile {
    arn = aws_iam_instance_profile.node.arn
  }

  network_interfaces {
    associate_public_ip_address = true
    security_groups             = [aws_security_group.node.id]
  }

  # Hop limit 1 keeps pods away from the node role, which can read the cluster join token.
  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 1
  }

  block_device_mappings {
    device_name = "/dev/sda1"

    ebs {
      volume_size           = local.disk_gb
      volume_type           = "gp3"
      encrypted             = true
      delete_on_termination = true
    }
  }

  # Provider default_tags do not reach instances launched by an ASG.
  dynamic "tag_specifications" {
    for_each = toset(["instance", "volume"])
    content {
      resource_type = tag_specifications.value
      tags = {
        Name      = local.name
        ManagedBy = "terraform"
        Project   = local.name
      }
    }
  }
}

resource "aws_autoscaling_group" "node" {
  name                = local.name
  min_size            = 0
  max_size            = local.max_nodes
  vpc_zone_identifier = data.aws_subnets.default.ids

  # AZRebalance would kill nodes without draining them.
  suspended_processes = ["AZRebalance"]

  launch_template {
    id      = aws_launch_template.node.id
    version = aws_launch_template.node.latest_version
  }

  # cluster-autoscaler reads these to know what a node looks like while there are none.
  dynamic "tag" {
    for_each = merge(
      {
        "k8s.io/cluster-autoscaler/node-template/label/${local.capacity_type_key}" = local.capacity_type
        "k8s.io/cluster-autoscaler/node-template/taint/${local.capacity_type_key}" = "${local.capacity_type}:NoSchedule"
      },
      { for k, v in local.allocatable : "k8s.io/cluster-autoscaler/node-template/resources/${k}" => v },
    )
    content {
      key                 = tag.key
      value               = tag.value
      propagate_at_launch = false
    }
  }

  lifecycle {
    ignore_changes = [desired_capacity] # owned by cluster-autoscaler
  }
}

# --- cluster-autoscaler credentials (used from the homelab, so no instance role) ---

resource "aws_iam_user" "autoscaler" {
  name = "${local.name}-autoscaler"
}

resource "aws_iam_user_policy" "autoscaler" {
  name = "${local.name}-autoscaler"
  user = aws_iam_user.autoscaler.name

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "Describe"
        Effect = "Allow"
        Action = [
          "autoscaling:DescribeAutoScalingGroups",
          "autoscaling:DescribeAutoScalingInstances",
          "autoscaling:DescribeLaunchConfigurations",
          "autoscaling:DescribeScalingActivities",
          "ec2:DescribeLaunchTemplateVersions",
        ]
        Resource = "*"
      },
      {
        Sid    = "Scale"
        Effect = "Allow"
        Action = [
          "autoscaling:SetDesiredCapacity",
          "autoscaling:TerminateInstanceInAutoScalingGroup",
        ]
        Resource = aws_autoscaling_group.node.arn
      },
    ]
  })
}

resource "aws_iam_access_key" "autoscaler" {
  user = aws_iam_user.autoscaler.name
}
