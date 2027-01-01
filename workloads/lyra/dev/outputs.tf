# outputs of the lyra monitoring apps

output "prometheus_name" {
  description = "name of the internal prometheus app"
  value       = module.prometheus.name
}

output "prometheus_url" {
  description = "internal https url of prometheus"
  value       = module.prometheus.url
}

output "grafana_name" {
  description = "name of the public grafana app"
  value       = module.grafana.name
}

output "grafana_url" {
  description = "https url of grafana"
  value       = module.grafana.url
}
