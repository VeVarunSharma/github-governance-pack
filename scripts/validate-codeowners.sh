#!/usr/bin/env bash
# validate-codeowners.sh — Validate CODEOWNERS file syntax and team references
# Usage: ./validate-codeowners.sh [path-to-codeowners] [org-name]

set -euo pipefail

CODEOWNERS="${1:-.github/CODEOWNERS}"
ORG="${2:-}"
ERRORS=0
WARNINGS=0
LINE_NUM=0

if [[ ! -f "$CODEOWNERS" ]]; then
  echo "ERROR: CODEOWNERS file not found at $CODEOWNERS"
  exit 1
fi

echo "=========================================="
echo " CODEOWNERS Validation: $CODEOWNERS"
echo "=========================================="
echo ""

while IFS= read -r line; do
  ((LINE_NUM++))

  # Skip empty lines and comments
  [[ -z "$line" || "$line" =~ ^[[:space:]]*# ]] && continue

  # Check basic format: should have at least a pattern and one owner
  PARTS=($line)
  if [[ ${#PARTS[@]} -lt 2 ]]; then
    echo "  ERROR  Line $LINE_NUM: Missing owner — '$line'"
    ((ERRORS++))
    continue
  fi

  PATTERN="${PARTS[0]}"
  OWNERS=("${PARTS[@]:1}")

  # Validate owners format
  for OWNER in "${OWNERS[@]}"; do
    if [[ "$OWNER" =~ ^@ ]]; then
      # Team or user reference
      if [[ "$OWNER" =~ ^@[a-zA-Z0-9_-]+/[a-zA-Z0-9_-]+$ ]]; then
        # Org/team format — check if team exists (if org provided)
        if [[ -n "$ORG" ]]; then
          TEAM_SLUG="${OWNER#@*/}"
          if ! gh api "orgs/$ORG/teams/$TEAM_SLUG" --silent 2>/dev/null; then
            echo "  WARN   Line $LINE_NUM: Team $OWNER may not exist in $ORG"
            ((WARNINGS++))
          fi
        fi
      elif [[ "$OWNER" =~ ^@[a-zA-Z0-9_-]+$ ]]; then
        # User format — valid syntax
        :
      else
        echo "  ERROR  Line $LINE_NUM: Invalid owner format '$OWNER'"
        ((ERRORS++))
      fi
    elif [[ "$OWNER" =~ ^[^@].*@.*\..+$ ]]; then
      # Email format — valid
      :
    else
      echo "  ERROR  Line $LINE_NUM: Invalid owner format '$OWNER' (expected @user, @org/team, or email)"
      ((ERRORS++))
    fi
  done
done < "$CODEOWNERS"

echo ""
echo "=========================================="
echo " Results: $LINE_NUM lines, $ERRORS errors, $WARNINGS warnings"
echo "=========================================="

exit $([[ $ERRORS -eq 0 ]] && echo 0 || echo 1)
