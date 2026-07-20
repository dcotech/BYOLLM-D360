output "app_name" {
  description = "Heroku app name"
  value       = heroku_app.ministral_connector.name
}

output "web_url" {
  description = "HTTPS URL of the deployed connector"
  value       = heroku_app.ministral_connector.web_url
}

output "git_url" {
  description = "Git remote URL for deploying the app code"
  value       = heroku_app.ministral_connector.git_url
}

output "chat_completions_endpoint" {
  description = "Full /chat/completions endpoint to register in Salesforce Model Builder"
  value       = "${heroku_app.ministral_connector.web_url}chat/completions"
}
