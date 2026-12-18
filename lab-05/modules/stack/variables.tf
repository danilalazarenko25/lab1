variable "env" {
  type        = string
  description = "integration or prod"
}

variable "image" {
  type        = string
  description = "The app image, by digest"

  validation {
    condition     = can(regex("@sha256:[0-9a-f]{64}$", var.image))
    error_message = "Pin the image by digest, not by tag."
  }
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
  type        = string
  description = "Not secret, differs per environment"
}

variable "copies" {
  type    = number
  default = 2
}

variable "edge_network" {
  type        = string
  description = "The front door's network, made by lab-05/edge"
  default     = "edge"
}
