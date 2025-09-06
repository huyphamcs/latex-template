#!/bin/bash

# compile.sh - LaTeX compilation script
# This script compiles LaTeX documents with proper handling of bibliography and cross-references

set -e  # Exit on any error

# Configuration
SOURCE_DIR="../src"
BUILD_DIR="../build"
OUTPUT_DIR="../output"
MAIN_FILE="main.tex"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Logging function
log() {
    echo -e "${GREEN}[$(date +'%Y-%m-%d %H:%M:%S')] $1${NC}"
}

error() {
    echo -e "${RED}[ERROR] $1${NC}" >&2
}

warning() {
    echo -e "${YELLOW}[WARNING] $1${NC}"
}

# Check if required directories exist
check_directories() {
    log "Checking directory structure..."
    
    if [ ! -d "$SOURCE_DIR" ]; then
        error "Source directory $SOURCE_DIR not found!"
        exit 1
    fi
    
    if [ ! -f "$SOURCE_DIR/$MAIN_FILE" ]; then
        error "Main file $SOURCE_DIR/$MAIN_FILE not found!"
        exit 1
    fi
    
    # Create output and build directories if they don't exist
    mkdir -p "$BUILD_DIR" "$OUTPUT_DIR"
}

# Clean build directory
clean_build() {
    log "Cleaning build directory..."
    rm -f "$BUILD_DIR"/*
}

# Compile LaTeX document
compile_latex() {
    log "Starting LaTeX compilation..."
    
    # Change to source directory for compilation
    cd "$SOURCE_DIR"
    
    # First compilation
    log "First pass compilation..."
    pdflatex -output-directory="$BUILD_DIR" -interaction=nonstopmode "$MAIN_FILE" > "$BUILD_DIR/compile.log" 2>&1
    
    # Check if bibliography exists and compile it
    if [ -f "../assets/bibliography/references.bib" ]; then
        log "Processing bibliography..."
        cd "$BUILD_DIR"
        bibtex "$(basename "$MAIN_FILE" .tex)" >> compile.log 2>&1 || warning "Bibliography compilation failed"
        cd "$SOURCE_DIR"
        
        # Second compilation (for bibliography)
        log "Second pass compilation (bibliography)..."
        pdflatex -output-directory="$BUILD_DIR" -interaction=nonstopmode "$MAIN_FILE" >> "$BUILD_DIR/compile.log" 2>&1
    fi
    
    # Third compilation (for cross-references)
    log "Final pass compilation (cross-references)..."
    pdflatex -output-directory="$BUILD_DIR" -interaction=nonstopmode "$MAIN_FILE" >> "$BUILD_DIR/compile.log" 2>&1
    
    # Check if PDF was generated successfully
    PDF_NAME="$(basename "$MAIN_FILE" .tex).pdf"
    if [ -f "$BUILD_DIR/$PDF_NAME" ]; then
        # Copy PDF to output directory
        cp "$BUILD_DIR/$PDF_NAME" "$OUTPUT_DIR/"
        log "Compilation successful! PDF saved to $OUTPUT_DIR/$PDF_NAME"
    else
        error "PDF generation failed! Check $BUILD_DIR/compile.log for details."
        exit 1
    fi
}

# Show compilation summary
show_summary() {
    log "Compilation Summary:"
    echo "  Source: $SOURCE_DIR/$MAIN_FILE"
    echo "  Output: $OUTPUT_DIR/$(basename "$MAIN_FILE" .tex).pdf"
    echo "  Build logs: $BUILD_DIR/"
    
    # Show any warnings from the log
    if [ -f "$BUILD_DIR/compile.log" ]; then
        WARNINGS=$(grep -c "Warning" "$BUILD_DIR/compile.log" 2>/dev/null || echo "0")
        if [ "$WARNINGS" -gt 0 ]; then
            warning "$WARNINGS warning(s) found. Check $BUILD_DIR/compile.log for details."
        fi
    fi
}

# Main execution
main() {
    log "LaTeX Compilation Script Started"
    
    check_directories
    clean_build
    compile_latex
    show_summary
    
    log "Compilation completed successfully!"
}

# Run main function
main "$@" 