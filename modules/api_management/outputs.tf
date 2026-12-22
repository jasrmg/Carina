# outputs of the api management module

output "id" {
  description = "resource id of the api management service"
  value       = module.avm.resource_id
}

output "name" {
  description = "name of the api management service"
  value       = module.avm.name
}

output "gateway_url" {
  description = "gateway url of the api management service"
  value       = module.avm.apim_gateway_url
}

output "tags" {
  description = "tags on the api management service"
  value       = merge(var.tags, local.standard_tags)
}
