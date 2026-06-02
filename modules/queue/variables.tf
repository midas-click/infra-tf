variable "queue_name" {
  type = string
}

variable "visibility_timeout_seconds" {
  type    = number
  default = 3600
}

variable "receive_wait_time_seconds" {
  type    = number
  default = 20
}

variable "tags" {
  type    = map(string)
  default = {}
}
