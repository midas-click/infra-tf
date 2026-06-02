variable "project" {
  type = string
}

variable "environment" {
  type = string
}

variable "repository_names" {
  type = set(string)
}

variable "tags" {
  type    = map(string)
  default = {}
}
