
variable "ami" {
  default = "ami-0637e31a254cf3d2d"  # Amazon Linux 2 HVM x86_64 in ap-south-1
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "region"{
  default = "ap-south-1"
}