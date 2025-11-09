output "instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.redhat8.id
}

output "public_ip" {
  description = "Public IP address of the instance"
  value       = aws_instance.redhat8.public_ip
}

output "private_ip" {
  description = "Private IP address of the instance"
  value       = aws_instance.redhat8.private_ip
}

output "availability_zone" {
  description = "Availability zone of the instance"
  value       = aws_instance.redhat8.availability_zone
}
