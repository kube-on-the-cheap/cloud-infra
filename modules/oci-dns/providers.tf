# Terraform Config
terraform {
  required_providers {
    digitalocean = {
      source  = "digitalocean/digitalocean"
      version = "~> 2.115"
    }
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "~> 5.30"
    }
  }
  backend "gcs" {}
}

# Providers
provider "digitalocean" {
}

provider "cloudflare" {
}
