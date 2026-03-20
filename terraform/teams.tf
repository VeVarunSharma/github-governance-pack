# teams.tf — Team Structure

resource "github_team" "teams" {
  for_each = var.teams

  name        = each.key
  description = each.value.description
  privacy     = each.value.privacy
}

resource "github_team_members" "members" {
  for_each = var.teams

  team_id = github_team.teams[each.key].id

  dynamic "members" {
    for_each = each.value.members
    content {
      username = members.value
      role     = "member"
    }
  }

  dynamic "members" {
    for_each = each.value.maintainers
    content {
      username = members.value
      role     = "maintainer"
    }
  }
}
