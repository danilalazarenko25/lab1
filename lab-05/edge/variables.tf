variable "docker_host" {
  type        = string
  description = "Docker engine address"
}

variable "port" {
  type        = number
  description = "The one published port"
}

variable "bind_ip" {
  type        = string
  description = "Address the port is bound to"
}
