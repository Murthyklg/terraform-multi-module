variable "cidr_block" {
  description = "The CIDR block for the VPC"
  type        = string
}

variable "name" {
  description = "The name of the VPC"
  type        = string
}
variable "subnet1_cidr" {
  description = "subnet1 cidr range"
  type        = string  
}
variable "subnet2_cidr" {
  description = "subnet2 cidr range"
  type        = string  
}
variable "availability_zone1" {
  description = "The availability zone for the subnet"
  type        = string  
}
variable "availability_zone2" {
  description = "The availability zone for the subnet"
  type        = string  
}