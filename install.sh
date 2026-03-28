#!/bin/bash

# Mac Setup Installation Script
# This script installs all tools listed in README.md
# Run with: bash install.sh

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Functions
print_header() {
    echo -e "\n${BLUE}════════════════════════════════════════${NC}"
    echo -e "${BLUE}$1${NC}"
    echo -e "${BLUE}════════════════════════════════════════${NC}\n"
}

print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_error() {
    echo -e "${RED}✗ $1${NC}"
}

print_info() {
    echo -e "${YELLOW}ℹ $1${NC}"
}

check_command() {
    if command -v "$1" &> /dev/null; then
        return 0
    else
        return 1
    fi
}

# Main script
print_header "Mac Setup - Installation Script"

echo -e "This script will install tools from your Mac Setup reference."
echo -e "Make sure Homebrew is installed first.\n"

# Check if Homebrew is installed
if ! check_command brew; then
    print_error "Homebrew not found. Install it from https://brew.sh/"
    exit 1
fi

print_success "Homebrew found"

# Ask user which categories to install
echo -e "\nSelect installation mode:"
echo "0) Quick Install (essentials only) ⚡ RECOMMENDED FOR NEW SETUP"
echo "1) All tools"
echo "2) Package Managers & Languages"
echo "3) Development & Build Tools"
echo "4) Databases & Services"
echo "5) CLI Tools & Utilities"
echo "6) DevOps & Cloud"
echo "7) Modern Tools"
echo "8) GUI Apps (Casks)"
echo ""

read -p "Enter choice (0-8, comma-separated for multiple): " choice

# Function to install packages
install_packages() {
    local category=$1
    shift
    local packages=("$@")
    
    print_header "Installing $category"
    
    for package in "${packages[@]}"; do
        if check_command "${package%@*}"; then
            print_info "$package already installed"
        else
            print_info "Installing $package..."
            brew install "$package" || print_error "Failed to install $package"
        fi
    done
}

# Package lists
QUICK_ESSENTIALS=(
    "git"
    "git-lfs"
    "nvm"
    "python@3.12"
    "python@3.11"
    "rust"
    "docker"
)

QUICK_CASKS=(
    "vs-code"
    "docker"
    "discord"
    "slack"
    "notion"
    "brave-browser"
    "antigravity"
    "utm"
)

PACKAGE_MANAGERS=(
    "ruby-install"
    "rbenv"
    "chruby"
    "python@3.12"
    "python@3.11"
    "nvm"
    "rust"
    "git"
    "git-lfs"
)

BUILD_TOOLS=(
    "cmake"
    "gradle"
    "maven"
    "ninja"
    "llvm"
)

DATABASES=(
    "mysql"
    "mongodb-community"
    "redis"
    "postgresql"
    "nginx"
)

CLI_TOOLS=(
    "wget"
    "tree"
    "the_silver_searcher"
    "htop"
    "watch"
    "yajl"
    "cmatrix"
    "cowsay"
    "fortune"
    "figlet"
    "lolcat"
    "sl"
)

DEVOPS=(
    "awscli"
    "azure-cli"
    "cloudflared"
    "docker"
    "docker-machine-driver-vmware"
)

MODERN=(
    "uv"
    "ollama"
    "yq"
)

CASKS=(
    "vs-code"
    "intellij-idea"
    "goland"
    "docker"
    "postman"
    "mongodb-compass"
    "multipass"
    "obs"
    "vlc"
    "copyclip"
    "raycast"
    "notion"
    "discord"
    "slack"
    "brave-browser"
    "antigravity"
    "utm"
    "mac-mouse-fix"
    "soduto"
)

# Process user choice
IFS=',' read -ra choices <<< "$choice"

for selected in "${choices[@]}"; do
    selected=$(echo "$selected" | xargs) # Trim whitespace
    
    case $selected in
        0)
            # Quick Install - Essentials only
            install_packages "Core Languages & Tools" "${QUICK_ESSENTIALS[@]}"
            print_header "Installing Essential GUI Apps (Casks)"
            for cask in "${QUICK_CASKS[@]}"; do
                print_info "Installing $cask..."
                brew install --cask "$cask" 2>/dev/null || print_info "$cask (not found or already installed)"
            done
            ;;
        1)
            install_packages "Package Managers & Languages" "${PACKAGE_MANAGERS[@]}"
            install_packages "Development & Build Tools" "${BUILD_TOOLS[@]}"
            install_packages "Databases & Services" "${DATABASES[@]}"
            install_packages "CLI Tools & Utilities" "${CLI_TOOLS[@]}"
            install_packages "DevOps & Cloud" "${DEVOPS[@]}"
            install_packages "Modern Tools" "${MODERN[@]}"
            print_header "Installing GUI Apps (Casks)"
            for cask in "${CASKS[@]}"; do
                print_info "Installing $cask..."
                brew install --cask "$cask" 2>/dev/null || print_info "$cask (not found or already installed)"
            done
            ;;
        2)
            install_packages "Package Managers & Languages" "${PACKAGE_MANAGERS[@]}"
            ;;
        3)
            install_packages "Development & Build Tools" "${BUILD_TOOLS[@]}"
            ;;
        4)
            install_packages "Databases & Services" "${DATABASES[@]}"
            ;;
        5)
            install_packages "CLI Tools & Utilities" "${CLI_TOOLS[@]}"
            ;;
        6)
            install_packages "DevOps & Cloud" "${DEVOPS[@]}"
            ;;
        7)
            install_packages "Modern Tools" "${MODERN[@]}"
            ;;
        8)
            print_header "Installing GUI Apps (Casks)"
            for cask in "${CASKS[@]}"; do
                print_info "Installing $cask..."
                brew install --cask "$cask" 2>/dev/null || print_info "$cask (not found or already installed)"
            done
            ;;
        *)
            print_error "Invalid choice: $selected"
            ;;
    esac
done

# Post-installation setup suggestions
print_header "Installation Complete!"

echo -e "Suggested next steps:\n"
echo "1. Update shell configuration:"
echo "   ${YELLOW}rbenv init${NC} # For Ruby"
echo "   ${YELLOW}nvm --version${NC} # For Node\n"

echo "2. Verify installations:"
echo "   ${YELLOW}git --version${NC}"
echo "   ${YELLOW}node --version${NC}"
echo "   ${YELLOW}python3 --version${NC}"
echo "   ${YELLOW}rustc --version${NC}\n"

echo "3. Configure your tools as needed in your shell config (~/.zshrc)\n"

print_success "All done!"
