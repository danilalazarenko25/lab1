variable "docker_host" {
  type = string
}

variable "image" {
  type        = string
  description = "The one image, by digest, from the pipeline"
}

variable "db_password" {
  type      = string
  sensitive = true
}

variable "app_secret" {
  type      = string
  sensitive = true
}

variable "cat_greeting" {
  type = string
}
