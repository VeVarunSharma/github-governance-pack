# rulesets.tf — Organization-Level Repository Rulesets

resource "github_organization_ruleset" "production_branches" {
  name        = "production-branch-protection"
  target      = "branch"
  enforcement = "active"

  conditions {
    ref_name {
      include = [for b in var.protected_branches : "~DEFAULT_BRANCH" == b ? "~DEFAULT_BRANCH" : "refs/heads/${b}"]
      exclude = []
    }
  }

  rules {
    pull_request {
      required_approving_review_count   = var.required_approving_review_count
      dismiss_stale_reviews_on_push     = true
      require_code_owner_review         = true
      require_last_push_approval        = true
    }

    required_status_checks {
      strict_required_status_checks_policy = true

      dynamic "required_check" {
        for_each = var.required_status_checks
        content {
          context = required_check.value
        }
      }
    }

    required_signatures = true

    non_fast_forward = true

    deletion = true

    required_linear_history = true
  }
}

resource "github_organization_ruleset" "tag_protection" {
  name        = "tag-protection"
  target      = "tag"
  enforcement = "active"

  conditions {
    ref_name {
      include = ["refs/tags/v*"]
      exclude = []
    }
  }

  rules {
    non_fast_forward = true
    deletion         = true
  }
}
