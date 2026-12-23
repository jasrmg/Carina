# outputs of a flowtify pull request preview

output "container_app_name" {
  description = "name of the preview container app"
  value       = module.container_app.name
}

output "container_app_url" {
  description = "https url of the preview container app"
  value       = module.container_app.url
}