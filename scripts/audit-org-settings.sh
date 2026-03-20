#!/usr/bin/env bash
# audit-org-settings.sh — Audit GitHub organization settings against governance policy
# Usage: ./audit-org-settings.sh <org-name>

set -euo pipefail

ORG="${1:?Usage: $0 <org-name>}"
PASS=0
WARN=0
FAIL=0

echo "=========================================="
echo " GitHub Org Governance Audit: $ORG"
echo "=========================================="
echo ""

check() {
  local label="$1" expected="$2" actual="$3"
  if [[ "$actual" == "$expected" ]]; then
    echo "  PASS  $label (=$actual)"
    ((PASS++))
  else
    echo "  FAIL  $label (expected=$expected, got=$actual)"
    ((FAIL++))
  fi
}

warn() {
  local label="$1" message="$2"
  echo "  WARN  $label — $message"
  ((WARN++))
}

# Fetch org settings
echo "[Organization Settings]"
ORG_DATA=$(gh api "orgs/$ORG" --jq '{
  two_factor: .two_factor_requirement_enabled,
  default_permission: .default_repository_permission,
  members_can_create_repos: .members_can_create_repositories,
  members_can_fork: .members_can_fork_private_repositories,
  web_commit_signoff: .web_commit_signoff_required
}')

check "Two-factor authentication required" "true" "$(echo "$ORG_DATA" | jq -r '.two_factor // "null"')"
check "Default repository permission" "read" "$(echo "$ORG_DATA" | jq -r '.default_permission // "null"')"
check "Members can create repositories" "false" "$(echo "$ORG_DATA" | jq -r '.members_can_create_repos // "null"')"
check "Members can fork private repos" "false" "$(echo "$ORG_DATA" | jq -r '.members_can_fork // "null"')"
check "Web commit sign-off required" "true" "$(echo "$ORG_DATA" | jq -r '.web_commit_signoff // "null"')"

# Check Copilot settings (if accessible)
echo ""
echo "[Copilot Settings]"
COPILOT_DATA=$(gh api "orgs/$ORG/copilot/billing" 2>/dev/null || echo '{}')
if [[ "$COPILOT_DATA" != "{}" ]]; then
  SEAT_MGMT=$(echo "$COPILOT_DATA" | jq -r '.seat_management_setting // "unknown"')
  if [[ "$SEAT_MGMT" == "assign_selected" ]]; then
    echo "  PASS  Copilot seat assignment: selected teams only"
    ((PASS++))
  else
    echo "  WARN  Copilot seat assignment: $SEAT_MGMT (consider restricting to selected teams)"
    ((WARN++))
  fi

  PUBLIC_SUGGESTIONS=$(echo "$COPILOT_DATA" | jq -r '.public_code_suggestions // "unknown"')
  check "Public code suggestions blocked" "block" "$PUBLIC_SUGGESTIONS"
else
  warn "Copilot settings" "Unable to access (may require admin permissions or Copilot Business/Enterprise)"
fi

# Check security features
echo ""
echo "[Security Features]"

# Check if secret scanning is enabled org-wide (sample first 5 repos)
echo "  Sampling repository security settings (first 10 repos)..."
REPOS=$(gh api "orgs/$ORG/repos?per_page=10&sort=updated" --jq '.[].name')
SEC_SCAN_COUNT=0
PUSH_PROT_COUNT=0
TOTAL_REPOS=0

for REPO in $REPOS; do
  ((TOTAL_REPOS++))
  REPO_SEC=$(gh api "repos/$ORG/$REPO" --jq '{
    secret_scanning: .security_and_analysis.secret_scanning.status,
    push_protection: .security_and_analysis.secret_scanning_push_protection.status
  }' 2>/dev/null || echo '{}')

  if [[ "$(echo "$REPO_SEC" | jq -r '.secret_scanning // "disabled"')" == "enabled" ]]; then
    ((SEC_SCAN_COUNT++))
  fi
  if [[ "$(echo "$REPO_SEC" | jq -r '.push_protection // "disabled"')" == "enabled" ]]; then
    ((PUSH_PROT_COUNT++))
  fi
done

echo "  INFO  Secret scanning enabled: $SEC_SCAN_COUNT/$TOTAL_REPOS sampled repos"
echo "  INFO  Push protection enabled: $PUSH_PROT_COUNT/$TOTAL_REPOS sampled repos"

if [[ $SEC_SCAN_COUNT -lt $TOTAL_REPOS ]]; then
  echo "  FAIL  Not all repos have secret scanning enabled"
  ((FAIL++))
else
  echo "  PASS  All sampled repos have secret scanning enabled"
  ((PASS++))
fi

# Summary
echo ""
echo "=========================================="
echo " Results: $PASS passed, $WARN warnings, $FAIL failed"
echo "=========================================="

exit $([[ $FAIL -eq 0 ]] && echo 0 || echo 1)
