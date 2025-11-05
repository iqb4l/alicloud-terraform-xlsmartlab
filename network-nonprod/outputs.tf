output "vpc_id" {
  description = "VPC ID"
  value       = module.vpc.vpc_id
}

output "vswitch_ids" {
  description = "Map of all vSwitch IDs"
  value       = module.vpc.vswitch_ids
}

output "vswitch_cidrs" {
  description = "Map of all vSwitch CIDRs"
  value = {
    for key, vsw in var.vpc.vswitches : key => vsw.cidr
  }
}

output "route_table_id" {
  description = "Route Table ID"
  value       = module.vpc.route_table_id
}

/*
output "customer_gateway_ids" {
  description = "Map of Customer Gateway IDs"
  value       = module.vpn_gateways.customer_gateway_ids
}

output "vpn_gateway_attachment_ids" {
  description = "Map of VPN Gateway Attachment IDs"
  value       = module.vpn_gateways.vpn_gateway_ids
}
*/