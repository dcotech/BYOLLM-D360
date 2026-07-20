terraform {
  required_providers {
    heroku = {
      source  = "heroku/heroku"
      version = "~> 5.4"
    }
  }
}

# Reads HEROKU_API_KEY from environment
provider "heroku" {}

resource "heroku_app" "ministral_connector" {
  name   = var.app_name
  region = var.region
  stack  = "heroku-24"

  buildpacks = ["heroku/nodejs"]

  organization {
    name = var.heroku_team
  }
}

resource "heroku_app_config_association" "ministral_connector" {
  app_id = heroku_app.ministral_connector.id

  vars = {
    HUGGING_FACE_API_URL   = var.hugging_face_api_url
    USE_THIRD_PARTY_ROUTER = "false"
    ALLOWED_ORIGINS        = var.allowed_origins
    PORT                   = "3000"
  }

  sensitive_vars = {
    HUGGING_FACE_API_KEY = var.hugging_face_api_key
  }
}

# Requires a deployed dyno — run `terraform apply` again after `git push heroku main`
resource "heroku_formation" "web" {
  app_id   = heroku_app.ministral_connector.id
  type     = "web"
  quantity = 1
  size     = var.dyno_size

  depends_on = [heroku_app_config_association.ministral_connector]
}
