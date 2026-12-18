variable "docker_host" {
  type        = string
  description = "Docker engine address"
}

variable "port" {
  type        = number
  description = "Proxy port"
}

variable "bind_ip" {
  type        = string
  description = "Proxy bind address"
}

variable "public_url" {
  type        = string
  description = "Public URL of the site"
}
