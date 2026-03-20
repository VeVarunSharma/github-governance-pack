# organization.tf — Organization-Level Governance Settings

resource "github_organization_settings" "governance" {
  billing_email                                                = "billing@example.com"
  name                                                         = var.github_org
  default_repository_permission                                = var.default_repository_permission
  members_can_create_repositories                              = var.members_can_create_repositories
  members_can_create_public_repositories                       = false
  members_can_create_private_repositories                      = var.members_can_create_repositories
  members_can_create_internal_repositories                     = var.members_can_create_repositories
  members_can_fork_private_repositories                        = var.members_can_fork_private_repositories
  web_commit_signoff_required                                  = var.web_commit_signoff_required
  dependabot_alerts_enabled_for_new_repositories               = var.dependabot_alerts_enabled
  dependabot_security_updates_enabled_for_new_repositories     = var.dependabot_security_updates_enabled
  dependency_graph_enabled_for_new_repositories                = true
  secret_scanning_enabled_for_new_repositories                 = var.secret_scanning_enabled
  secret_scanning_push_protection_enabled_for_new_repositories = var.secret_scanning_push_protection_enabled
}
