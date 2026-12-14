source "amazon-ebs" "ubuntu-image" {
  ami_name      = "${var.owner}-ubuntu-no-ssm-agent-{{timestamp}}"
  region        = var.aws_region
  instance_type = var.aws_instance_type

  tags = {
    Name = "${var.owner}-ubuntu-no-ssm-agent"
  }

  source_ami_filter {
    filters = {
      virtualization-type = "hvm"
      name                = "ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"
      root-device-type    = "ebs"
    }
    owners      = ["099720109477"]
    most_recent = true
  }

  communicator = "ssh"
  ssh_username = "ubuntu"
}

build {
  sources = ["source.amazon-ebs.ubuntu-image"]

  provisioner "shell" {
    inline = [
      "echo 'Stopping and disabling SSM agent if present...'",
      "sudo systemctl stop snap.amazon-ssm-agent.amazon-ssm-agent.service || true",
      "sudo systemctl disable snap.amazon-ssm-agent.amazon-ssm-agent.service || true",
      "echo 'Removing SSM agent snap...'",
      "sudo snap remove amazon-ssm-agent || true",
      "echo 'Verifying removal...'",
      "if snap list | grep -q amazon-ssm-agent; then echo 'ERROR: SSM agent still present'; exit 1; else echo 'SSM agent successfully removed.'; fi"
    ]
  }
}