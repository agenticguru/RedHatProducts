data "aws_ami" "redhat8" {
  most_recent = true
  owners      = ["309956199498"] # Red Hat

  filter {
    name   = "name"
    values = ["RHEL-8.*-x86_64-*"]
  }
}

resource "aws_instance" "redhat8" {
  ami                    = data.aws_ami.redhat8.id
  instance_type          = var.instance_type
  key_name               = var.key_name
  subnet_id              = var.subnet_id
  vpc_security_group_ids = var.security_group_ids
  availability_zone      = var.availability_zone

  root_block_device {
    volume_type = var.root_volume_type
    volume_size = var.root_volume_size
    encrypted   = var.encrypt_root_volume
  }

  tags = merge(var.tags, {
    Name = var.instance_name
  })
}
