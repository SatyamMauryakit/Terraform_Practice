variable "ec2_default_type" {
    description = "The type of AWS instance to create"
    default     = "t3.micro"
  
}

variable "ec2_default_root_storage_size" {
    default = 15
    type = number
  
}

variable "ec2_ami_id" {
    description = "The AMI ID for the EC2 instance"
    default     = "ami-02b8269d5e85954ef"
   type       = string
}


variable "env" {
    default = "prd"
    type = string
  
}