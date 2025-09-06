# LaTeX Document Template

A professional LaTeX project template for academic reports, papers, and documents with automated build system.

## Project Structure

```
├── src/                    # LaTeX source files
│   ├── main.tex           # Main academic report
├── assets/                # Project assets
│   ├── images/            # Image files (PNG, JPG)
│   ├── bibliography/      # Bibliography files (.bib)
│   └── styles/            # LaTeX style files (.sty)
├── output/                # Generated PDF files
├── build/                 # Build artifacts (temporary files)
├── scripts/              # Build and utility scripts
│   └── compile.sh        # Main compilation script
├── docs/                 # Documentation
├── build.sh              # Main build script
├── README.md             # This file
└── .gitignore            # Git ignore rules
```

## Prerequisites

Before using this template, ensure you have LaTeX installed on your system:

### Ubuntu/Debian
```bash
sudo apt-get update
sudo apt-get install texlive-full
```

### Fedora
```bash
sudo dnf install texlive-scheme-full
```

### Arch Linux
```bash
sudo pacman -S texlive-most
```

### macOS
```bash
brew install --cask mactex
```

### Windows
Download and install [MiKTeX](https://miktex.org/) or [TeX Live](https://www.tug.org/texlive/).

## Quick Start

1. **Clone or download this template**
2. **Edit your document**:
   - Modify `src/main.tex` with your content
   - Add images to `assets/images/`
   - Add bibliography entries to `assets/bibliography/references.bib`
3. **Build your document**:
   ```bash
   ./build.sh
   ```
4. **Find your PDF** in the `output/` directory

## Usage

### Building Documents

To compile your LaTeX document:

```bash
# Basic compilation
./build.sh

# Clean build (removes previous build artifacts)
./build.sh --clean

# Show help
./build.sh --help
```

### Adding Content

#### Text and Sections
Edit `src/main.tex` to add your content. The template includes:
- Title page with abstract
- Table of contents
- Common sections (Introduction, Literature Review, Methodology, Results, Discussion, Conclusion)
- Bibliography

#### Images
1. Place image files in `assets/images/`
2. Reference them in your LaTeX document:
   ```latex
   \begin{figure}[h]
       \centering
       \includegraphics[width=0.8\textwidth]{../assets/images/your-image.png}
       \caption{Your image caption}
       \label{fig:your-label}
   \end{figure}
   ```

#### Bibliography
1. Add entries to `assets/bibliography/references.bib`:
   ```bibtex
   @article{author2023,
       title={Your Article Title},
       author={Author, First and Author, Second},
       journal={Journal Name},
       year={2023},
       volume={1},
       pages={1--10}
   }
   ```
2. Cite in your document:
   ```latex
   This is a citation \cite{author2023}.
   ```

#### Custom Styles
Add custom LaTeX style files (`.sty`) to `assets/styles/` and include them in your document:
```latex
\usepackage{../assets/styles/your-style}
```

## Build Process

The build system performs the following steps:

1. **Prerequisite Check**: Verifies LaTeX installation
2. **Directory Setup**: Creates necessary directories
3. **First Compilation**: Generates initial PDF
4. **Bibliography Processing**: Processes .bib files with BibTeX
5. **Second Compilation**: Integrates bibliography
6. **Final Compilation**: Resolves cross-references
7. **Output Generation**: Copies final PDF to output directory

## Build Artifacts

- **Logs**: All compilation logs are saved in `build/compile.log`
- **Temporary Files**: LaTeX auxiliary files are kept in `build/`
- **Final Output**: PDF files are placed in `output/`

## Customization

### Changing the Main File
To use a different main LaTeX file, edit `scripts/compile.sh` and change:
```bash
MAIN_FILE="your-file.tex"
```

### Adding Multiple Documents
To compile multiple documents, create additional scripts in the `scripts/` directory or modify the existing compilation script.

### Custom Build Steps
Add custom build steps by modifying `scripts/compile.sh` or creating additional scripts.

## Troubleshooting

### Common Issues

1. **"pdflatex not found"**
   - Install a complete LaTeX distribution (see Prerequisites)

2. **Bibliography not appearing**
   - Ensure `references.bib` exists in `assets/bibliography/`
   - Check that citations exist in your document
   - Verify BibTeX syntax in your .bib file

3. **Images not displaying**
   - Check image file paths are correct
   - Ensure image files exist in `assets/images/`
   - Verify image formats are supported (PNG, JPG, PDF)

4. **Compilation errors**
   - Check `build/compile.log` for detailed error messages
   - Ensure all required packages are installed
   - Verify LaTeX syntax in your document

### Getting Help

- Check the compilation log: `build/compile.log`
- Run with verbose output: Add debugging to compile script
- Verify prerequisites: `./build.sh --help`

## Contributing

Feel free to enhance this template by:
- Adding new LaTeX packages
- Improving the build system
- Adding example content
- Creating additional style files

## License

This template is provided as-is for educational and professional use. Modify as needed for your projects.

---

**Happy LaTeX writing!** 📝 