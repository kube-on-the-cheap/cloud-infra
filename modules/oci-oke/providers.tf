# Terraform Config
terraform {
  required_providers {
    oci = {
      source  = "oracle/oci"
      version = "~> 9.15"
    }
    local = {
      source  = "hashicorp/local"
      version = "~> 2.9"
    }
    tls = {
      source  = "hashicorp/tls"
      version = "~> 4.4"
    }
    # sops = {
    #   source = "lokkersp/sops"
    #   version = "0.6.10"
    # }
  }
  backend "gcs" {}
}

# Variables
variable "tenancy_ocid" {
  type        = string
  description = "The OCI Tenancy ID"
}

variable "region" {
  type        = string
  description = "The OCI region name"
}

# Providers
provider "oci" {
}

# provider "sops" {
#   # Configuration options
# }
