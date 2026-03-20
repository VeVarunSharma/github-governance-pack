# variables.tf — Configurable Governance Inputs

variable "github_org" {
  description = "GitHub organization name"
  type        = string
}

variable "default_repository_permission" {
  description = "Base permission for org members (none, read, write, admin)"
  type        = string
  default     = "read"

  validation {
    condition     = contains(["none", "read", "write", "admin"], var.default_repository_permission)
    error_message = "Must be one of: none, read, write, admin."
  }
}

variable "members_can_create_repositories" {
  description = "Allow org members to create repositories"
  type        = bool
  default     = false
}

variable "members_can_fork_private_repositories" {
  description = "Allow org members to fork private repos"
  type        = bool
  default     = false
}

variable "web_commit_signoff_required" {
  description = "Require sign-off on web-based commits"
  type        = bool
  default     = true
}

variable "dependabot_alerts_enabled" {
  description = "Enable Dependabot alerts for all repos"
  type        = bool
  default     = true
}

variable "dependabot_security_updates_enabled" {
  description = "Enable Dependabot security updates for all repos"
  type        = bool
  default     = true
}

variable "secret_scanning_enabled" {
  description = "Enable secret scanning for all repos"
  type        = bool
  default     = true
}

variable "secret_scanning_push_protection_enabled" {
  description = "Enable push protection for all repos"
  type        = bool
  default     = true
}

variable "teams" {
  description = "Map of team slug to team configuration"
  type = map(object({
    description = string
    privacy     = optional(string, "closed")
    members     = optional(list(string), [])
    maintainers = optional(list(string), [])
  }))
  default = {}
}

variable "protected_branches" {
  description = "List of branch name patterns to protect via rulesets"
  type        = list(string)
  default     = ["main", "release/*"]
}

variable "required_approving_review_count" {
  description = "Minimum number of PR approvals required"
  type        = number
  default     = 2
}

variable "required_status_checks" {
  description = "Status checks required before merge"
  type        = list(string)
  default     = ["ci/build", "security/codeql"]
}
