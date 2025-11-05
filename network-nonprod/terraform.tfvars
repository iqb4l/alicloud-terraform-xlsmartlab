#Common
env                         = "nonprod"
project                     = "xlsmartlab"
region                      = "ap-southeast-5"
network_nonprod_account_id  = "5970658962665818"
app_nonprod_account_id      = "5911658962680614"
terraform_role_name         = "TerraformDeploymentRole"
azs                         = ["ap-southeast-5a", "ap-southeast-5b"]
tr_cidr                     = "192.168.0.0/24"

vpc = {
  vpc_primary_cidr   = "10.154.8.0/22"
  vpc_secondary_cidr = "10.154.12.0/22"
  
  vswitches = {
    # Public vSwitches
    public-a = {
      name          = "public-zone-a"
      cidr          = "10.154.9.0/25"
      zone_id       = "ap-southeast-5a"
      type          = "public"
    }
    public-b = {
      name          = "public-zone-b"
      cidr          = "10.154.11.0/25"
      zone_id       = "ap-southeast-5b"
      type          = "public"
    }
    
    # Application vSwitches
    application-a = {
      name          = "application-zone-a"
      cidr          = "10.154.8.0/24"
      zone_id       = "ap-southeast-5a"
      type          = "application"
    }
    application-b = {
      name          = "application-zone-b"
      cidr          = "10.154.10.0/24"
      zone_id       = "ap-southeast-5b"
      type          = "application"
    }
    
    # Pod vSwitches
    pod-a = {
      name          = "pod-zone-a"
      cidr          = "10.154.12.0/23"
      zone_id       = "ap-southeast-5a"
      type          = "pod"
    }
    pod-b = {
      name          = "pod-zone-b"
      cidr          = "10.154.14.0/23"
      zone_id       = "ap-southeast-5b"
      type          = "pod"
    }
    
    # Database vSwitches
    database-a = {
      name          = "database-zone-a"
      cidr          = "10.154.9.128/25"
      zone_id       = "ap-southeast-5a"
      type          = "database"
    }
    database-b = {
      name          = "database-zone-b"
      cidr          = "10.154.11.128/25"
      zone_id       = "ap-southeast-5b"
      type          = "database"
    }
    
  }
}