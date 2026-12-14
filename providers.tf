terraform {
  required_version = ">= 1.10.0"

  required_providers {
    restapi = {
      source  = "Mastercard/restapi"
      version = "3.0.0"
    }
    github = {
      source  = "integrations/github"
      version = "6.7.5"
    }
  }
}

provider "github" {
  owner = var.github_owner
}
variable "access" {
  type      = string
  sensitive = true
  ephemeral = true
}
provider "restapi" {
  uri = "https://api.github.com"
  headers = {
    Authorization = "Bearer ${var.access}"
    Accept        = "application/vnd.github+json"
  }
  write_returns_object = true
}
