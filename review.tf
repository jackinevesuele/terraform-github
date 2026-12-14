variable "collaborator_login" {
  type    = string
  default = ""
}
resource "github_repository_collaborator" "reviewer" {
  count      = var.collaborator_login == "" ? 0 : 1
  repository = github_repository.lab.name
  username   = var.collaborator_login
  permission = "push"
}
locals {
  reviews = "/repos/${var.github_owner}/${github_repository.lab.name}/branches/main/protection/required_pull_request_reviews"
}
resource "restapi_object" "main" {
  path          = local.reviews
  create_method = "PATCH"
  read_path     = local.reviews
  update_method = "PATCH"
  update_path   = local.reviews
  id_attribute  = "url"
  data = jsonencode({
    url                             = "https://api.github.com${local.reviews}"
    require_code_owner_reviews      = false
    require_last_push_approval      = false
    dismiss_stale_reviews           = true
    required_approving_review_count = 1
  })
  update_data = jsonencode({ dismiss_stale_reviews = true, required_approving_review_count = 1 })
  lifecycle {
    prevent_destroy = true
  }
}
