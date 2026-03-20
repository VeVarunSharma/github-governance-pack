# main.tf — GitHub Provider Configuration

terraform {
  required_version = ">= 1.5"

  required_providers {
    github = {
      source  = "integrations/github"
      version = "~> 6.0"
    }
  }

  # Recommended: configure remote backend for state
  # backend "s3" {}
  # backend "azurerm" {}
}

provider "github" {
  owner = var.github_org
  # Token provided via GITHUB_TOKEN environment variable
  # Or via GitHub App: app_auth { ... }
}
