# Installation and Testing Guide

## Quick Install

### Method 1: Install Directly in VS Code

1. Copy the `quartz-vscode-extension` folder to your VS Code extensions directory:

   **Linux/macOS:**
   ```bash
   cp -r quartz-vscode-extension ~/.vscode/extensions/quartz-language-1.0.0
   ```

   **Windows (PowerShell):**
   ```powershell
   Copy-Item -Recurse quartz-vscode-extension "$env:USERPROFILE\.vscode\extensions\quartz-language-1.0.0"
   ```

2. Restart VS Code

3. Open any `.qz` file to see syntax highlighting in action!

### Method 2: Package and Install as VSIX

1. Install the VS Code Extension Manager:
   ```bash
   npm install -g @vscode/vsce
   ```

2. Package the extension:
   ```bash
   cd quartz-vscode-extension
   vsce package
   ```

3. Install the generated `.vsix` file:
   - Open VS Code
   - Press `Ctrl+Shift+P` (or `Cmd+Shift+P` on macOS)
   - Type "Extensions: Install from VSIX..."
   - Select the `quartz-language-1.0.0.vsix` file

### Method 3: Development Mode

For testing during development:

1. Open the `quartz-vscode-extension` folder in VS Code
2. Press `F5` to launch Extension Development Host
3. A new VS Code window will open with the extension loaded
4. Open any `.qz` file in the new window to test

## Testing

Once installed, test with one of your existing Quartz files:

```bash
code samples/demos/demo_comprehensive.qz
```

You should see:
- Keywords highlighted in different colors
- Strings and comments properly colored
- Function and class names distinguished
- Operators and punctuation marked
- String interpolation `\{expressions}` highlighted

## Verification

To verify the extension is installed:

1. Open VS Code
2. Go to Extensions (Ctrl+Shift+X)
3. Search for "Quartz" in the installed extensions
4. You should see "Quartz Language Support"

## Customizing Colors

The syntax highlighting uses standard TextMate scopes. You can customize colors in your VS Code settings:

```json
{
  "editor.tokenColorCustomizations": {
    "textMateRules": [
      {
        "scope": "keyword.control.quartz",
        "settings": {
          "foreground": "#C586C0"
        }
      }
    ]
  }
}
```

## Troubleshooting

### Extension Not Loading

1. Check that the extension folder name matches: `quartz-language-1.0.0`
2. Ensure all files are present (package.json, syntaxes/, etc.)
3. Check VS Code's developer console: Help > Toggle Developer Tools

### Syntax Highlighting Not Working

1. Verify the file extension is `.qz` or `.qzb`
2. Check the language mode in the bottom right corner of VS Code
3. Manually set the language: Click the language indicator and select "Quartz"

### Reinstalling

To reinstall:
```bash
# Remove old version
rm -rf ~/.vscode/extensions/quartz-language-*

# Copy new version
cp -r quartz-vscode-extension ~/.vscode/extensions/quartz-language-1.0.0

# Restart VS Code
```
