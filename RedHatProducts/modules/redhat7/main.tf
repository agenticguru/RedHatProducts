data "aws_ami" "redhat7" {
  most_recent = true
  owners      = ["309956199498"] # Red Hat

  filter {
    name   = "name"
    values = ["RHEL-7.*-x86_64-*"]
  }
}

resource "aws_instance" "redhat7" {
  ami           = data.aws_ami.redhat7.id
  instance_type = var.instance_type
  key_name      = var.key_name

  tags = {
    Name = var.instance_name
  }
}
