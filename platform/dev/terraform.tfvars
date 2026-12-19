# non secret inputs for the dev platform

address_space = ["10.10.0.0/16"]

subnets = {
  container-apps = {
    address_prefixes = ["10.10.0.0/23"]
    delegation = {
      name         = "container-apps"
      service_name = "Microsoft.App/environments"
      actions      = ["Microsoft.Network/virtualNetworks/subnets/join/action"]
    }
  }
  private-endpoints = {
    address_prefixes = ["10.10.2.0/24"]
  }
}