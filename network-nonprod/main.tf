terraform {
  
  backend "oss" {
    bucket              = "xlsmart-poc-terraform-backend-new"
    region              = "ap-southeast-5"
    key                 = "xlsmartlab-network-nonprod/terraform.tfstate"
    tablestore_endpoint = "https://xlsmartpoc-tf.ap-southeast-5.ots.aliyuncs.com"
    tablestore_table    = "terraform_state_lock"
  }
}

# Providers
provider "alicloud" {
  alias  = "management"
  region = var.region
}

provider "alicloud" {
  alias  = "network_nonprod"
  region = var.region

  assume_role {
    role_arn           = "acs:ram::${var.network_nonprod_account_id}:role/${var.terraform_role_name}"
    session_name       = "terraform-network-nonprod"
    session_expiration = 3600
  }
}

provider "alicloud" {
  alias  = "app_nonprod"
  region = var.region

  assume_role {
    role_arn           = "acs:ram::${var.app_nonprod_account_id}:role/${var.terraform_role_name}"
    session_name       = "terraform-app-nonprod"
    session_expiration = 3600
  }
}