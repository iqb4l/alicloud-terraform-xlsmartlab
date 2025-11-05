locals {
  env         = var.env
  region      = var.region
  project     = var.project
  name_prefix = format("%s-%s", local.project, local.env)


  common_tags = {
    Environment = var.env
    Project     = var.project
    ManagedBy   = "TerraformManaged"
  }
  
  # ACK addon configuration
  ack_addons = [
    {
      name = "terway-controlplane"
      config = jsonencode({
        ENITrunking = "true"
      })
    },
    {
      name = "terway-eniip"
      config = jsonencode({
        NetworkPolicy = "true"
        ENITrunking   = "true"
        IPVlan        = "true"
      })
    },
    { name = "metrics-server", config = "" },
    { name = "coredns", config = "" },
    { name = "managed-security-inspector", config = "" },
    { name = "csi-plugin", config = "" },
    { name = "managed-csiprovisioner", config = "" },
    {
      name = "storage-operator"
      config = jsonencode({
        CnfsOssEnable = "false"
        CnfsNasEnable = "false"
      })
    },
    { name = "ack-node-local-dns", config = "" },
  ]
}