variable "app_name" {
  description = "Unique Heroku app name (must be globally unique, 3-30 chars, lowercase letters/numbers/hyphens)"
  type        = string
}

variable "region" {
  description = "Heroku region to deploy the app (us or eu)"
  type        = string
  default     = "us"
}

variable "hugging_face_api_key" {
  description = "HuggingFace API key with Inference API access"
  type        = string
  sensitive   = true
}

variable "hugging_face_api_url" {
  description = "HuggingFace Inference API base URL"
  type        = string
  default     = "https://api-inference.huggingface.co/models"
}

variable "allowed_origins" {
  description = "Comma-separated list of allowed CORS origins (e.g. your Salesforce org domain)"
  type        = string
}

variable "dyno_size" {
  description = "Heroku dyno size (eco, basic, standard-1x, standard-2x)"
  type        = string
  default     = "eco"
}

variable "heroku_team" {
  description = "Heroku team (organization) to deploy the app under"
  type        = string
}

variable "use_third_party_router" {
  description = "Set to 'true' to route through HuggingFace Router (Together AI) instead of direct Serverless Inference API"
  type        = string
  default     = "false"
}
