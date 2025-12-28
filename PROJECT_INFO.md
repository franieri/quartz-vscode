# Quartz VS Code Extension - Complete Package

## Overview

This is a complete VS Code extension providing syntax highlighting for the Quartz programming language.

## What's Included

### Core Extension Files

1. **package.json** - Extension manifest with language definition
2. **language-configuration.json** - Language configuration (brackets, comments, auto-closing)
3. **syntaxes/quartz.tmLanguage.json** - TextMate grammar for syntax highlighting

### Documentation

4. **README.md** - User documentation
5. **CHANGELOG.md** - Version history
6. **INSTALL.md** - Installation instructions
7. **LICENSE** - MIT License

### Assets

8. **icons/quartz-icon.svg** - Extension icon
9. **examples/sample.qz** - Sample Quartz file for testing

## Features

### Comprehensive Syntax Highlighting

✅ **Keywords**
- Control flow: `if`, `else`, `while`, `for`, `do`, `break`, `continue`, `return`
- Exception handling: `try`, `catch`, `finally`, `throw`
- Declarations: `class`, `fn`, `let`, `const`, `var`, `import`, `as`, `new`

✅ **Data Types**
- Primitives: `int`, `string`, `bool`, `double`, `float`, `void`, `any`, `null`
- Custom classes and types

✅ **Operators**
- Arithmetic: `+`, `-`, `*`, `/`, `%`, `++`, `--`, `+=`, `-=`, `*=`, `/=`, `%=`
- Comparison: `==`, `!=`, `<`, `>`, `<=`, `>=`
- Logical: `&&`, `||`, `!`
- Arrow: `->`

✅ **Special Features**
- String interpolation: `\{expression}` inside strings
- Line comments: `// comment`
- Block comments: `/* comment */`
- Function definitions and calls
- Class definitions and instantiation
- Proper number highlighting (integers, floats, hex, scientific notation)

### Editor Features

✅ **Auto-closing pairs** for brackets, quotes, and parentheses
✅ **Code folding** for functions and classes
✅ **Smart indentation** rules
✅ **Comment toggling** with keyboard shortcuts
✅ **Bracket matching**

## Quick Start

### Installation

Copy to your VS Code extensions directory:

```bash
# Linux/macOS
cp -r quartz-vscode-extension ~/.vscode/extensions/quartz-language-1.0.0

# Restart VS Code
```

### Testing

Open any `.qz` file:

```bash
code examples/sample.qz
```

### Packaging (Optional)

Create a `.vsix` package for distribution:

```bash
npm install -g @vscode/vsce
cd quartz-vscode-extension
vsce package
```

## File Structure

```
quartz-vscode-extension/
├── package.json                    # Extension manifest
├── language-configuration.json     # Language config
├── README.md                       # User documentation
├── CHANGELOG.md                    # Version history
├── LICENSE                         # MIT License
├── INSTALL.md                      # Installation guide
├── .vscodeignore                   # Packaging exclusions
├── syntaxes/
│   └── quartz.tmLanguage.json     # TextMate grammar
├── icons/
│   └── quartz-icon.svg            # Extension icon
└── examples/
    └── sample.qz                   # Test file
```

## Customization

### Custom Color Themes

Add to your `settings.json`:

```json
{
  "editor.tokenColorCustomizations": {
    "textMateRules": [
      {
        "scope": "keyword.control.quartz",
        "settings": { "foreground": "#C586C0", "fontStyle": "bold" }
      },
      {
        "scope": "storage.type.primitive.quartz",
        "settings": { "foreground": "#4EC9B0" }
      },
      {
        "scope": "entity.name.function.quartz",
        "settings": { "foreground": "#DCDCAA" }
      },
      {
        "scope": "string.quoted.double.quartz",
        "settings": { "foreground": "#CE9178" }
      },
      {
        "scope": "comment.line.double-slash.quartz",
        "settings": { "foreground": "#6A9955", "fontStyle": "italic" }
      }
    ]
  }
}
```

## TextMate Scopes

The extension uses these scopes for syntax highlighting:

- `keyword.control.quartz` - Control flow keywords
- `keyword.other.quartz` - Other keywords
- `storage.type.primitive.quartz` - Primitive types
- `entity.name.type.class.quartz` - Class names
- `entity.name.function.quartz` - Function definitions
- `entity.name.function.call.quartz` - Function calls
- `string.quoted.double.quartz` - Double-quoted strings
- `comment.line.double-slash.quartz` - Line comments
- `comment.block.quartz` - Block comments
- `constant.numeric.integer.quartz` - Integer numbers
- `constant.language.quartz` - Language constants (true, false, null)
- `keyword.operator.*.quartz` - Various operators

## Compatibility

- **VS Code Version**: 1.74.0 or higher
- **Platform**: Windows, macOS, Linux
- **File Extensions**: `.qz`, `.qzb`

## Contributing

To contribute improvements:

1. Modify the grammar in `syntaxes/quartz.tmLanguage.json`
2. Test in Extension Development Host (press F5)
3. Update version in `package.json`
4. Document changes in `CHANGELOG.md`

## Support

For issues or questions about the Quartz language itself, refer to the main Quartz project repository.

## License

MIT License - See LICENSE file for details

---

**Enjoy coding in Quartz with beautiful syntax highlighting! 💎**
