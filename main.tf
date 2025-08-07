# Configure the Docker Provider
terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.1"
    }
  }
}

provider "docker" {}

# Pull the nginx image
resource "docker_image" "nginx" {
  name         = "nginx:latest"
  keep_locally = false
}

# Create a container
resource "docker_container" "nginx" {
  image = docker_image.nginx.image_id
  name  = "tutorial"
  
  ports {
    internal = 80
    external = 8000
  }
  
  # Optional: Add environment variables
  env = [
    "NGINX_HOST=localhost",
    "NGINX_PORT=80"
  ]
  
  # Optional: Add labels
  labels {
    label = "environment"
    value = "development"
  }
  
  # Optional: Set restart policy
  restart = "unless-stopped"
}

# Output the container ID and port
output "container_id" {
  description = "ID of the Docker container"
  value       = docker_container.nginx.id
}

output "container_name" {
  description = "Name of the Docker container"
  value       = docker_container.nginx.name
}

output "external_port" {
  description = "External port of the container"
  value       = docker_container.nginx.ports[0].external
}