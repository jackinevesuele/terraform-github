variable "webhook_url" {
  type      = string
  sensitive = true
}
resource "github_repository_webhook" "events" {
  repository = github_repository.lab.name
  active     = false
  events     = ["issues", "pull_request"]

  configuration {
    url          = var.webhook_url
    content_type = "json"
    insecure_ssl = false
  }
}
