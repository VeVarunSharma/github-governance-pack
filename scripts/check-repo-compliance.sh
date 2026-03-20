#!/usr/bin/env bash
# check-repo-compliance.sh — Find repos missing required governance files
# Usage: ./check-repo-compliance.sh <org-name> [--limit N]

set -euo pipefail

ORG="${1:?Usage: $0 <org-name> [--limit N]}"
LIMIT="${3:-30}"

echo "=========================================="
echo " Repository Compliance Check: $ORG"
echo "=========================================="
echo ""

REQUIRED_FILES=(
  "CODEOWNERS:.github/CODEOWNERS or CODEOWNERS"
  "SECURITY.md:SECURITY.md"
  ".github/dependabot.yml:.github/dependabot.yml"
  ".github/copilot-instructions.md:.github/copilot-instructions.md"
)

COMPLIANT=0
NON_COMPLIANT=0
TOTAL=0

REPOS=$(gh api "orgs/$ORG/repos?per_page=$LIMIT&sort=updated" --jq '.[].full_name')

for REPO in $REPOS; do
  ((TOTAL++))
  MISSING=()

  # Check CODEOWNERS (can be in .github/, docs/, or root)
  HAS_CODEOWNERS=false
  for LOC in ".github/CODEOWNERS" "CODEOWNERS" "docs/CODEOWNERS"; do
    if gh api "repos/$REPO/contents/$LOC" --silent 2>/dev/null; then
      HAS_CODEOWNERS=true
      break
    fi
  done
  [[ "$HAS_CODEOWNERS" == "false" ]] && MISSING+=("CODEOWNERS")

  # Check other required files
  for ENTRY in "SECURITY.md" ".github/dependabot.yml" ".github/copilot-instructions.md"; do
    if ! gh api "repos/$REPO/contents/$ENTRY" --silent 2>/dev/null; then
      MISSING+=("$ENTRY")
    fi
  done

  # Check branch protection on default branch
  DEFAULT_BRANCH=$(gh api "repos/$REPO" --jq '.default_branch' 2>/dev/null || echo "main")
  HAS_PROTECTION=$(gh api "repos/$REPO/branches/$DEFAULT_BRANCH/protection" --silent 2>/dev/null && echo "true" || echo "false")
  [[ "$HAS_PROTECTION" == "false" ]] && MISSING+=("branch-protection")

  if [[ ${#MISSING[@]} -eq 0 ]]; then
    echo "  OK    $REPO"
    ((COMPLIANT++))
  else
    echo "  GAPS  $REPO — missing: ${MISSING[*]}"
    ((NON_COMPLIANT++))
  fi
done

echo ""
echo "=========================================="
echo " Results: $COMPLIANT/$TOTAL compliant, $NON_COMPLIANT with gaps"
echo "=========================================="

exit $([[ $NON_COMPLIANT -eq 0 ]] && echo 0 || echo 1)
