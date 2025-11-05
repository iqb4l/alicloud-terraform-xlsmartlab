module "vpc" {
  source = "git@github.com:iqb4l/tfmodule-alicloud-vpc.git?ref=v1.0.0"
  providers = {alicloud = alicloud.app_nonprod}
    
  vpc_name           = "${local.name_prefix}"
  vpc_primary_cidr   = var.vpc.vpc_primary_cidr
  vpc_secondary_cidr = var.vpc.vpc_secondary_cidr
  
  vswitches = {
    for key, config in var.vpc.vswitches : key => {
      name    = "${local.name_prefix}-${config.name}"
      cidr    = config.cidr
      zone_id = config.zone_id
    }
  }
}