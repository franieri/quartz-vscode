#!/bin/bash

# Install script for Quartz VS Code Extension

echo "================================================"
echo "  Quartz Language Extension Installer"
echo "================================================"
echo ""

# Detect OS
if [[ "$OSTYPE" == "linux-gnu"* ]] || [[ "$OSTYPE" == "darwin"* ]]; then
    VSCODE_EXT_DIR="$HOME/.vscode/extensions"
elif [[ "$OSTYPE" == "msys" ]] || [[ "$OSTYPE" == "win32" ]]; then
    VSCODE_EXT_DIR="$USERPROFILE/.vscode/extensions"
else
    echo "❌ Unsupported operating system"
    exit 1
fi

EXT_NAME="quartz-language-1.0.0"
SOURCE_DIR="$(pwd)"
TARGET_DIR="$VSCODE_EXT_DIR/$EXT_NAME"

echo "📁 Source directory: $SOURCE_DIR"
echo "📁 Target directory: $TARGET_DIR"
echo ""

# Check if VS Code extensions directory exists
if [ ! -d "$VSCODE_EXT_DIR" ]; then
    echo "❌ VS Code extensions directory not found: $VSCODE_EXT_DIR"
    echo "   Please make sure VS Code is installed."
    exit 1
fi

# Remove old version if exists
if [ -d "$TARGET_DIR" ]; then
    echo "🗑️  Removing old version..."
    rm -rf "$TARGET_DIR"
fi

# Create target directory
echo "📦 Installing extension..."
mkdir -p "$TARGET_DIR"

# Copy files
cp -r "$SOURCE_DIR"/* "$TARGET_DIR/"

# Verify installation
if [ -f "$TARGET_DIR/package.json" ]; then
    echo ""
    echo "✅ Extension installed successfully!"
    echo ""
    echo "📝 Next steps:"
    echo "   1. Restart VS Code"
    echo "   2. Open any .qz file"
    echo "   3. Enjoy syntax highlighting!"
    echo ""
    echo "Test with: code examples/sample.qz"
    echo ""
else
    echo ""
    echo "❌ Installation failed!"
    echo "   Please check file permissions and try again."
    exit 1
fi

exit 0
