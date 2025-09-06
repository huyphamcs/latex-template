#!/bin/bash

# build.sh - Main build script for LaTeX project
# This script orchestrates the entire build process

set -e  # Exit on any error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
COMPILE_SCRIPT="$SCRIPT_DIR/scripts/compile.sh"

# Logging function
log() {
    echo -e "${GREEN}[BUILD] $1${NC}"
}

error() {
    echo -e "${RED}[BUILD ERROR] $1${NC}" >&2
}

info() {
    echo -e "${BLUE}[BUILD INFO] $1${NC}"
}

# Check prerequisites
check_prerequisites() {
    log "Checking prerequisites..."
    
    # Check if LaTeX is installed
    if ! command -v pdflatex &> /dev/null; then
        error "pdflatex not found! Please install a LaTeX distribution (e.g., texlive)."
        echo "  Ubuntu/Debian: sudo apt-get install texlive-full"
        echo "  Fedora: sudo dnf install texlive-scheme-full"
        echo "  Arch: sudo pacman -S texlive-most"
        exit 1
    fi
    
    # Check if bibtex is available
    if ! command -v bibtex &> /dev/null; then
        error "bibtex not found! Please install a complete LaTeX distribution."
        exit 1
    fi
    
    # Check if compile script exists
    if [ ! -f "$COMPILE_SCRIPT" ]; then
        error "Compilation script not found at $COMPILE_SCRIPT"
        exit 1
    fi
    
    log "Prerequisites check passed!"
}

# Make compile script executable
setup_permissions() {
    log "Setting up script permissions..."
    chmod +x "$COMPILE_SCRIPT"
}

# Show build information
show_build_info() {
    info "LaTeX Project Build System"
    info "=========================="
    info "Project: $(basename "$SCRIPT_DIR")"
    info "Build time: $(date)"
    info "LaTeX version: $(pdflatex --version | head -1)"
    echo ""
}

# Main build function
main() {
    show_build_info
    check_prerequisites
    setup_permissions
    
    log "Starting LaTeX document compilation..."
    
    # Change to scripts directory and run compile script
    cd "$SCRIPT_DIR/scripts"
    ./compile.sh
    
    log "Build process completed successfully!"
    echo ""
    info "Output files are available in the 'output' directory"
    info "Build logs are available in the 'build' directory"
}

# Parse command line arguments
case "${1:-}" in
    --help|-h)
        echo "Usage: $0 [options]"
        echo ""
        echo "Options:"
        echo "  --help, -h    Show this help message"
        echo "  --clean, -c   Clean build directory before compilation"
        echo ""
        echo "This script compiles LaTeX documents in the src/ directory"
        echo "and outputs PDF files to the output/ directory."
        exit 0
        ;;
    --clean|-c)
        log "Cleaning build directory..."
        rm -rf "$SCRIPT_DIR/build"/*
        log "Build directory cleaned!"
        ;;
esac

# Run main build process
main "$@" 