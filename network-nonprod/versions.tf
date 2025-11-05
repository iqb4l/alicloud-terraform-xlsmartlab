terraform {
    required_version = ">= 1.5.0"
    required_providers {
      alicloud = {
        source  = "aliyun/alicloud"
        version = "~> 1.260.1"
      }
    }
}

provider "alicloud" {
  region = "ap-southeast-5"
}