############################################################
# Input Variables
############################################################
variable "vpc_id" {
  description = "VPC ID where the EC2 instance will be launched"
  type        = string
}

variable "key_name" {
  description = "AWS Key Pair name for SSH access"
  type        = string
}

variable "instance_type" {
  description = "EC2 Instance Type"
  type        = string
  default     = "t2.micro"
}

variable "tags" {
  description = "Tags for resources"
  type        = map(string)
  default = {
    Env  = "dev"
    Name = "Docker-Engine"
  }
}
