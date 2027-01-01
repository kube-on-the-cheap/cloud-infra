terraform {
  source = "../../..//modules/object-storage"
}

include "general" {
  path = find_in_parent_folders("general.include.hcl")
}

dependency "oci-oke" {
  config_path  = "../oci-oke"
  mock_outputs = jsondecode(file("../oci-oke/output-values.mock.json"))
}

inputs = {
  # Grant access
  oke_iam_dynamic_group_workers_name = dependency.oci-oke.outputs.oke_iam_dynamic_group_workers_name

  # https://docs.oracle.com/en-us/iaas/Content/FreeTier/freetier_topic-Always_Free_Resources.htm#objectstorage
  oci_buckets = {
    "velero" = {
      storage_tier         = "Standard"
      versioning           = "Disabled"
      auto_tiering         = "InfrequentAccess"
      lifecycle            = "60 days, delete"
      create_s3_access_key = true
    }
    "pgzitadel" = {
      storage_tier         = "Standard"
      versioning           = "Disabled"
      auto_tiering         = "InfrequentAccess"
      lifecycle            = "90 days, delete"
      create_s3_access_key = true
    }
    # Nightly pg_dump copies from the understairs homelab cluster. It cannot read
    # OCI Vault (InstancePrincipal is OKE-only), so its key is delivered with SOPS.
    "understairs-postgres" = {
      storage_tier                  = "Standard"
      versioning                    = "Disabled"
      lifecycle                     = "30 days, delete"
      create_s3_access_key          = true
      store_s3_credentials_in_vault = false
    }
  }
}
