#!/bin/bash

# OAPilot One-Line Installer for GitHub
# Usage: curl -fsSL https://raw.githubusercontent.com/EdgeWardIO/OAPilot/main/oapilot-installer.sh | bash

set -e

# EdgeWardIO/OAPilot repository configuration
REPO_URL="https://github.com/EdgeWardIO/OAPilot"
REPO_NAME="OAPilot"
BRANCH="main"

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

echo "🤖 OAPilot One-Line Installer"
echo "============================="
echo "Installing OAPilot - Offline AI Pilot System"
echo ""

# Check OS compatibility
if [[ "$OSTYPE" != "linux-gnu"* ]]; then
    print_error "This installer is designed for Linux/Ubuntu/WSL2"
    print_error "Current OS: $OSTYPE"
    exit 1
fi

# Check available memory
available_mem=$(free -m | awk 'NR==2{print $7}')
if [ "$available_mem" -lt 3072 ]; then
    print_warning "Available memory: ${available_mem}MB (Recommended: 4GB+)"
    print_warning "OAPilot may run slowly with limited memory"
fi

# Check disk space
available_disk=$(df -BG . | awk 'NR==2{print int($4)}')
if [ "$available_disk" -lt 10 ]; then
    print_error "Insufficient disk space: ${available_disk}GB (Required: 15GB+)"
    exit 1
fi

# Install curl if not available
if ! command -v curl &> /dev/null; then
    print_status "Installing curl..."
    sudo apt update && sudo apt install -y curl
fi

# Clone or download the repository
print_status "Downloading OAPilot from GitHub..."
if [ -d "oapilot" ]; then
    print_warning "Directory 'oapilot' exists. Removing..."
    rm -rf oapilot
fi

# Try git clone first, fallback to wget
if command -v git &> /dev/null; then
    print_status "Cloning repository..."
    git clone ${REPO_URL}.git oapilot
else
    print_status "Git not found, downloading archive..."
    curl -L "${REPO_URL}/archive/${BRANCH}.tar.gz" -o oapilot.tar.gz
    tar -xzf oapilot.tar.gz
    mv "${REPO_NAME}-${BRANCH}" oapilot
    rm oapilot.tar.gz
fi

cd oapilot

# Make scripts executable
chmod +x scripts/*.sh *.sh 2>/dev/null || true

print_success "OAPilot downloaded successfully!"

# Check if install script exists
if [ ! -f "install.sh" ]; then
    print_error "Installation script not found!"
    print_error "Please check the repository structure"
    exit 1
fi

print_status "Starting automated installation..."
echo ""

# Run the installer
./install.sh

print_success "🎉 OAPilot installation completed!"
echo ""
echo "🚀 Quick start options:"
echo ""
echo "   Option 1 - Download model and start:"
echo "   ./quick-start.sh"
echo ""
echo "   Option 2 - Manual start:"
echo "   ollama pull phi3:mini"
echo "   ./scripts/start.sh"
echo ""
echo "🌐 Access OAPilot:"
echo "   Web Interface: http://localhost:8080"
echo "   API Docs: http://localhost:8080/docs"
echo ""
echo "🛑 To stop: ./scripts/stop.sh"
echo ""
echo "📚 Documentation: docs/"
echo "🔧 Configuration: backend/.env"
echo ""
print_status "Installation completed successfully!"