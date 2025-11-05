variable "env" {
  type        = string
  description = "Environment name"
}

variable "project" {
  type        = string
  description = "Project name"
}

variable "region" {
  type        = string
  description = "Alibaba Cloud region"
}

variable "azs" {
  type        = list(string)
  description = "Availability zones"
}

variable "network_nonprod_account_id" {
  description = "Network NonProd account ID"
  type        = string
}

variable "app_nonprod_account_id" {
  description = "App NonProd account ID"
  type        = string
}

variable "terraform_role_name" {
  description = "Terraform deployment role name"
  type        = string
}

variable "vpc" {
  type = object({
    vpc_primary_cidr   = string
    vpc_secondary_cidr = string
    vswitches = map(object({
      name        = string
      cidr        = string
      zone_id     = string
      type        = string
    }))
  })
  description = "VPC and vSwitch configuration"
}

# Networking Variables
variable "tr_cidr" {
  type        = string
  description = "Transit Router CIDR"
}

# VPN Gateway Variables
variable "customer_gateways" {
  description = "Map of Customer Gateways for VPN connections"
  type = map(object({
    ip_address = string
    name       = string
    asn        = string
  }))
  default = {}
}

variable "vpn_gateways" {
  description = "Map of VPN Gateways to create"
  type = map(object({
    attachment_name    = string
    network_type       = string
    local_subnets      = list(string)
    remote_subnets     = list(string)
    enable_tunnels_bgp = optional(bool, false)
    tunnel_options_specification = list(object({
      customer_gateway_key = string
      enable_nat_traversal = optional(string, null)
      enable_dpd           = optional(string, null)
      tunnel_ike_config = optional(list(object({
        ike_auth_alg = optional(string, null)
        local_id     = optional(string, null)
        ike_enc_alg  = optional(string, null)
        ike_version  = optional(string, null)
        ike_mode     = optional(string, null)
        ike_lifetime = optional(string, null)
        psk          = optional(string, null)
        remote_id    = optional(string, null)
        ike_pfs      = optional(string, null)
      })), [])
      tunnel_bgp_config = optional(list(object({
        local_asn    = optional(string, null)
        tunnel_cidr  = optional(string, null)
        local_bgp_ip = optional(string, null)
      })), [])
      tunnel_ipsec_config = optional(list(object({
        ipsec_pfs      = optional(string, null)
        ipsec_enc_alg  = optional(string, null)
        ipsec_auth_alg = optional(string, null)
        ipsec_lifetime = optional(number, null)
      })), [])
    }))
  }))
  default = {}
}

# VPN Attachment Variables
variable "vpn_attachments" {
  description = "Map of VPN Gateway attachments to connect to CEN Transit Router"
  type = map(object({
    attachment_name            = string
    description                = optional(string)
    auto_publish_route_enabled = optional(bool)
    charge_type                = optional(string)
  }))
  default = {}
}