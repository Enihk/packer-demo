variable "owner" {
  type        = string
  description = "Owner tag to which the artifacts belong"
}

variable "aws_region" {
  type        = string
  description = "AWS Region for image"
}

variable "aws_instance_type" {
  type        = string
  description = "Instance Type for Image"
}