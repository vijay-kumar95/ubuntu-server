############################################################
# Security Group: SSH from my IP
############################################################
resource "aws_security_group" "ssh_access" {
  name        = "ssh_access_from_my_ip"
  description = "Allow SSH only from my current public IP"
  vpc_id      = var.vpc_id

  ingress {
    description = "SSH from my IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [format("%s/32", trimspace(data.http.my_ip.response_body))]
  }

    ingress {
    description = "Allow all inbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"    # -1 : all protocols
    cidr_blocks = [format("%s/32", trimspace(data.http.my_ip.response_body))]  # all traffic from my ip

  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = var.tags
}

############################################################
# EC2 Instance
############################################################
resource "aws_instance" "Docker-Engine" {
  ami                         = data.aws_ami.ubuntu.id
  instance_type               = var.instance_type
  key_name                    = var.key_name
  vpc_security_group_ids      = [aws_security_group.ssh_access.id]
  associate_public_ip_address = true

  tags = var.tags
}


# Stop an existing EC2 instance
# resource "aws_ec2_instance_state" "stop_instance" {
#   instance_id = aws_instance.Docker-Engine.id
#   state       = "stopped"  # Can be "running", "stopped", "terminated"
# }

# Star an existing EC2 instance
# resource "aws_ec2_instance_state" "stop_instance" {
#   instance_id = aws_instance.Docker-Engine.id
#   state       = "running" # Can be "running", "stopped", "terminated"
# }
