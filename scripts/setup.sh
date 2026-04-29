#!/usr/bin/env bash
# SPDX-License-Identifier: CC-BY-4.0 OR MIT OR Apache-2.0
#
# Setup script for skills-suite development environment.
# Installs all tools required by the local quality gate and CI pipeline.
#
# Usage: ./scripts/setup.sh [--check-only]

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
CHECK_ONLY=false

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

usage() {
    echo "Usage: $0 [--check-only]"
    echo "  --check-only  Check if dependencies are installed without installing"
    exit 1
}

while [[ $# -gt 0 ]]; do
    case $1 in
        --check-only)
            CHECK_ONLY=true
            shift
            ;;
        -h|--help)
            usage
            ;;
        *)
            echo "Unknown option: $1"
            usage
            ;;
    esac
done

# Track missing dependencies
MISSING=()

# Check if a command exists
check_command() {
    local cmd=$1
    local name=$2
    if command -v "$cmd" &> /dev/null; then
        local version
        version=$($cmd --version 2>/dev/null | head -1 || echo "unknown")
        echo -e "${GREEN}✓${NC} $name: $version"
        return 0
    else
        echo -e "${RED}✗${NC} $name: not found"
        MISSING+=("$name:$cmd")
        return 1
    fi
}

# Check for Node.js and npm
check_nodejs() {
    if command -v node &> /dev/null && command -v npm &> /dev/null; then
        local node_version npm_version
        node_version=$(node --version)
        npm_version=$(npm --version)
        echo -e "${GREEN}✓${NC} Node.js: $node_version, npm: $npm_version"
        return 0
    else
        echo -e "${RED}✗${NC} Node.js/npm: not found (required for most tools)"
        MISSING+=("nodejs:node")
        return 1
    fi
}

# Install npm package globally
install_npm_global() {
    local package=$1
    local binary=${2:-$package}
    
    if [[ "$CHECK_ONLY" == true ]]; then
        return 1
    fi
    
    echo -e "${YELLOW}Installing $package via npm...${NC}"
    npm install -g "$package"
}

# Install cargo package
install_cargo() {
    local package=$1
    local binary=$2
    
    if [[ "$CHECK_ONLY" == true ]]; then
        return 1
    fi
    
    if command -v cargo &> /dev/null; then
        echo -e "${YELLOW}Installing $package via cargo...${NC}"
        cargo install "$package"
    else
        echo -e "${RED}cargo not found. Please install Rust toolchain first.${NC}"
        echo "  See: https://rustup.rs/"
        return 1
    fi
}

# Install via system package manager (best effort)
install_system() {
    local package=$1
    
    if [[ "$CHECK_ONLY" == true ]]; then
        return 1
    fi
    
    if command -v apt-get &> /dev/null; then
        echo -e "${YELLOW}Installing $package via apt-get...${NC}"
        sudo apt-get update && sudo apt-get install -y "$package"
    elif command -v brew &> /dev/null; then
        echo -e "${YELLOW}Installing $package via brew...${NC}"
        brew install "$package"
    elif command -v pacman &> /dev/null; then
        echo -e "${YELLOW}Installing $package via pacman...${NC}"
        sudo pacman -S "$package"
    else
        echo -e "${RED}No supported package manager found. Please install $package manually.${NC}"
        return 1
    fi
}

echo "=== Skills Suite Development Environment Setup ==="
echo "Project root: $PROJECT_ROOT"
echo ""

# Check prerequisites
echo "Checking prerequisites..."
check_nodejs
echo ""

# Define tools and their installation methods
declare -A TOOLS_PNPM=(
    ["markdownlint-cli2"]="markdownlint-cli2"
    ["@redocly/cli"]="redocly"
    ["ajv-cli"]="ajv"
    ["@mermaid-js/mermaid-cli"]="mmdc"
)

declare -A TOOLS_CARGO=(
    ["lychee"]="lychee"
)

declare -A TOOLS_SYSTEM=(
    ["plantuml"]="plantuml"
)

echo "Checking required tools..."

# Check npm-based tools
for package in "${!TOOLS_NPM[@]}"; do
    binary="${TOOLS_NPM[$package]}"
    if ! check_command "$binary" "$package"; then
        install_npm_global "$package" "$binary"
    fi
done

# Check cargo-based tools
for package in "${!TOOLS_CARGO[@]}"; do
    binary="${TOOLS_CARGO[$package]}"
    if ! check_command "$binary" "$package"; then
        install_cargo "$package" "$binary"
    fi
done

# Check system packages
for package in "${!TOOLS_SYSTEM[@]}"; do
    if ! check_command "$package" "$package"; then
        install_system "$package"
    fi
done

# Special case: adr-lint (custom script)
echo ""
echo "Checking adr-lint..."
if [[ -x "$SCRIPT_DIR/adr-lint.sh" ]]; then
    echo -e "${GREEN}✓${NC} adr-lint: local script available at scripts/adr-lint.sh"
else
    echo -e "${YELLOW}Note: adr-lint.sh script not found or not executable.${NC}"
fi

echo ""

# Summary
if [[ ${#MISSING[@]} -eq 0 ]]; then
    echo -e "${GREEN}=== All dependencies installed ===${NC}"
    echo ""
    echo "You can now run the local quality gate:"
    echo "  markdownlint-cli2 '**/*.md'"
    echo "  lychee --no-progress '**/*.md'"
    exit 0
else
    if [[ "$CHECK_ONLY" == true ]]; then
        echo -e "${RED}=== Missing dependencies ===${NC}"
        echo "Run $0 (without --check-only) to install."
        exit 1
    else
        echo -e "${YELLOW}=== Setup complete with warnings ===${NC}"
        echo "Some tools may require manual installation or are not yet implemented."
        exit 0
    fi
fi
