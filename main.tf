terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "4.7.0"
    }

    random = {
      source  = "hashicorp/random"
    }
  }
}

provider "docker" {
  host = "unix:///Users/miller/.docker/run/docker.sock"
}

# Variables
variable "container_count" {
  description = "Number of containers to create"
  type        = number
  default     = 2
}

variable "container_names" {
  description = "Base names of the containers"
  type        = list(string)
  default     = ["orange", "orange"]
}

# Random String
resource "random_string" "random_name" {
  count   = var.container_count
  length  = 4
  special = false
  upper   = false
}

# Image Pull
resource "docker_image" "apple" {
  name = "nodered/node-red:latest"
}

# Create Containers
resource "docker_container" "orange" {
  count = var.container_count

  image = docker_image.apple.image_id

  name = join("-", [
    var.container_names[count.index],
    random_string.random_name[count.index].id
  ])

  ports {
    internal = 1880
    external = 1880 + count.index
  }
}

# Output
output "container_information" {
  value = [
    for i in docker_container.orange :
    join("->", [
      i.name,
      i.network_data[0].ip_address,
      i.ports[0].external
    ])
  ]
}
