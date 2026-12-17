terraform {
  required_version = ">= 1.6"

  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
}

provider "docker" {
  host = var.docker_host
}

resource "random_password" "db" {
  length  = 24
  special = false
}

resource "docker_network" "lab04" {
  name = "lab04"
}

resource "docker_volume" "pgdata" {
  name = "lab04-pgdata"
}

resource "docker_image" "postgres" {
  name         = "postgres:16-alpine"
  keep_locally = true
}

resource "docker_image" "nginx" {
  name         = "nginx:1.27-alpine"
  keep_locally = true
}

resource "docker_container" "db" {
  name  = "db"
  image = docker_image.postgres.image_id

  networks_advanced {
    name = docker_network.lab04.name
  }

  env = [
    "POSTGRES_PASSWORD=${random_password.db.result}",
  ]

  volumes {
    volume_name    = docker_volume.pgdata.name
    container_path = "/var/lib/postgresql/data"
  }
}

resource "docker_container" "web" {
  count = 2

  name     = "web-${count.index}"
  hostname = "web-${count.index}"
  image    = docker_image.nginx.image_id

  networks_advanced {
    name = docker_network.lab04.name
  }

  upload {
    file    = "/etc/nginx/conf.d/default.conf"
    content = <<-EOT
      server {
        listen 80;
        location /health { return 200 "ok\n"; }
        location /whoami { return 200 "$hostname\n"; }
      }
    EOT
  }
}

resource "docker_container" "proxy" {
  name  = "proxy"
  image = docker_image.nginx.image_id

  networks_advanced {
    name = docker_network.lab04.name
  }

  ports {
    internal = 80
    external = var.port
    ip       = var.bind_ip
  }

  upload {
    file = "/etc/nginx/conf.d/default.conf"
    content = templatefile("${path.module}/nginx.conf.tftpl", {
      backends = docker_container.web[*].name
    })
  }
}
