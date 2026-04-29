variable "region" {
  description = "The AWS region to create resources in."
  type = string
  
}
variable "ami_id" {
  description = "ami id for instance"
  type = string
}
variable "instance_type" {
  description = "Type of instance to create"
   type = string

}
variable "subnet_ids" {
  type = list(string)
}

variable "instance_count" {
  type = number
}
variable "key_name" {
  type = string
}