############################################################
# Output the EC2 public IP
############################################################
output "ec2_public_ip" {
  description = "Public IP address of the Ubuntu EC2 instance"
  value       = aws_instance.Docker-Engine.public_ip
}
