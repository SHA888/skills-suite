#!/usr/bin/env bash
# SPDX-License-Identifier: CC-BY-4.0 OR MIT OR Apache-2.0
#
# ADR linter for skills-suite.
# Validates that ADRs conform to the required format per ADR-0002.
#
# Usage: ./scripts/adr-lint.sh [directory]
# Default directory: docs/adr/

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEFAULT_DIR="$(dirname "$SCRIPT_DIR")/docs/adr"
TARGET_DIR="${1:-$DEFAULT_DIR}"

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

ERRORS=0
WARNINGS=0

# Required sections in ADR body (after frontmatter)
REQUIRED_SECTIONS=(
    "Context"
    "Decision"
    "Consequences"
    "Falsifying outcome"
    "Alternatives considered"
)

# Check for YAML frontmatter
check_frontmatter() {
    local file=$1
    local content
    content=$(cat "$file")
    
    # Check for YAML delimiters
    if ! echo "$content" | head -1 | grep -q '^---$'; then
        echo -e "${RED}ERROR${NC}: $file missing YAML frontmatter start '---'"
        ((ERRORS++))
        return 1
    fi
    
    # Check for required frontmatter fields
    if ! echo "$content" | grep -qE '^status: (Proposed|Accepted|Deprecated|Superseded)$'; then
        echo -e "${RED}ERROR${NC}: $file missing or invalid 'status' field"
        ((ERRORS++))
    fi
    
    if ! echo "$content" | grep -qE '^reversibility: (two-way door|one-way door)$'; then
        echo -e "${RED}ERROR${NC}: $file missing or invalid 'reversibility' field"
        ((ERRORS++))
    fi
    
    if ! echo "$content" | grep -qE '^date: [0-9]{4}-[0-9]{2}-[0-9]{2}$'; then
        echo -e "${RED}ERROR${NC}: $file missing or invalid 'date' field"
        ((ERRORS++))
    fi
    
    return 0
}

# Check for required sections
check_sections() {
    local file=$1
    local content
    # Strip frontmatter for section checking
    content=$(sed '0,/^---$/d' "$file" | sed '0,/^---$/d')
    
    for section in "${REQUIRED_SECTIONS[@]}"; do
        if ! echo "$content" | grep -qE "^## ${section}$"; then
            echo -e "${RED}ERROR${NC}: $file missing required section '${section}'"
            ((ERRORS++))
        fi
    done
    
    # Check for Supersedes section (optional but recommended)
    if ! echo "$content" | grep -qE "^## Supersedes$"; then
        echo -e "${YELLOW}WARNING${NC}: $file missing 'Supersedes' section (optional but recommended)"
        ((WARNINGS++))
    fi
}

# Check for non-trivial falsifying outcome
check_falsifying_outcome() {
    local file=$1
    local content
    content=$(sed '0,/^---$/d' "$file" | sed '0,/^---$/d')
    
    # Extract falsifying outcome section
    local falsifying
    falsifying=$(echo "$content" | sed -n '/^## Falsifying outcome$/,/^## /p' | grep -v "^## " | head -10)
    
    # Check for platitudes
    if echo "$falsifying" | grep -qiE "(scalability issues|poor maintainability|performance problems)"; then
        echo -e "${RED}ERROR${NC}: $file 'Falsifying outcome' contains platitudes (scalability/maintainability without specifics)"
        ((ERRORS++))
    fi
    
    # Check for empty or minimal content
    local line_count
    line_count=$(echo "$falsifying" | grep -v '^$' | wc -l)
    if [[ $line_count -lt 2 ]]; then
        echo -e "${RED}ERROR${NC}: $file 'Falsifying outcome' section is too short (need specific, measurable outcomes)"
        ((ERRORS++))
    fi
}

# Main linting logic
echo "=== ADR Linter ==="
echo "Checking directory: $TARGET_DIR"
echo ""

if [[ ! -d "$TARGET_DIR" ]]; then
    echo -e "${RED}ERROR${NC}: Directory $TARGET_DIR does not exist"
    exit 1
fi

# Find all .md files except template.md
mapfile -t ADR_FILES < <(find "$TARGET_DIR" -name '*.md' -not -name 'template.md' | sort)

if [[ ${#ADR_FILES[@]} -eq 0 ]]; then
    echo -e "${YELLOW}WARNING${NC}: No ADR files found in $TARGET_DIR"
    exit 0
fi

echo "Found ${#ADR_FILES[@]} ADR(s) to check"
echo ""

for file in "${ADR_FILES[@]}"; do
    basename=$(basename "$file")
    echo "Checking: $basename"
    
    check_frontmatter "$file"
    check_sections "$file"
    check_falsifying_outcome "$file"
done

echo ""
echo "=== Results ==="
if [[ $ERRORS -eq 0 ]]; then
    echo -e "${GREEN}✓ All checks passed${NC}"
    if [[ $WARNINGS -gt 0 ]]; then
        echo -e "${YELLOW}  ($WARNINGS warning(s))${NC}"
    fi
    exit 0
else
    echo -e "${RED}✗ Found $ERRORS error(s)${NC}"
    if [[ $WARNINGS -gt 0 ]]; then
        echo -e "${YELLOW}  ($WARNINGS warning(s))${NC}"
    fi
    exit 1
fi
