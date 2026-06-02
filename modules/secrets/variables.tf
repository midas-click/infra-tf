variable "project" {
  type = string
}

variable "environment" {
  type = string
}

variable "secret_names" {
  type = set(string)
}

variable "tags" {
  type    = map(string)
  default = {}
}
