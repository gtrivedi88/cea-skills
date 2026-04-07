#!/bin/bash
# setup.sh -- Check optional dependencies for doc-peer-review skill
# The skill works without these, but they enhance binary file support.

echo "Checking optional dependencies for doc-peer-review..."
echo ""

check_dep() {
    local cmd="$1"
    local purpose="$2"
    local install_hint="$3"
    if command -v "$cmd" &>/dev/null; then
        echo "  [OK] $cmd found -- $purpose"
    else
        echo "  [MISSING] $cmd not found -- $purpose"
        echo "    Install: $install_hint"
    fi
}

check_dep "pandoc" \
    "Converts .docx and .pdf to plain text for review" \
    "brew install pandoc  OR  sudo dnf install pandoc  OR  sudo apt install pandoc"

check_dep "python3" \
    "Extracts text from .docx via zipfile module (fallback)" \
    "Usually pre-installed on Linux/macOS"

echo ""
echo "Note: All dependencies are optional. The skill works on .adoc, .md,"
echo "      .dita, and .xml files without any external tools."
echo ""
echo "To install the skill:"
echo "  Personal:  cp -r . ~/.claude/skills/doc-peer-review"
echo "  Project:   cp -r . .claude/skills/doc-peer-review"
