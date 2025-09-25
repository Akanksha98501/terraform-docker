terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 2.16"
    }
  }
}

provider "docker" {}

# Pull and use the standard Nginx image
resource "docker_image" "nginx" {
  name         = "nginx:latest"
  keep_locally = true
}

# Create a container from the image
resource "docker_container" "nginx_container" {
  name  = "my_nginx"
  image = docker_image.nginx.name

  ports {
    internal = 80
    external = 8080
  }

  # Keep Nginx running in the foreground
  command = ["nginx", "-g", "daemon off;"]
}
