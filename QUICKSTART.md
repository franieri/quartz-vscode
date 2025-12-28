# 🚀 Quick Start - Quartz VS Code Extension

## ⚡ 1-Minute Install

```bash
cd /home/aranha/dev/quartz/quartz-vscode-extension
./install.sh
```

Then **restart VS Code** and open any `.qz` file!

---

## 🎨 What You Get

### Syntax Highlighting for:

✅ **Keywords**: `if`, `else`, `while`, `for`, `class`, `fn`, `import`, `return`, `try`, `catch`, `throw`  
✅ **Types**: `int`, `string`, `bool`, `double`, `float`, `void`, `null`  
✅ **Operators**: `+`, `-`, `*`, `/`, `==`, `!=`, `&&`, `||`, `+=`, `-=`  
✅ **Strings**: Including interpolation `\{expression}`  
✅ **Comments**: Line `//` and block `/* */`  
✅ **Numbers**: Integers, floats, hex `0xFF`, scientific `1.5e10`  
✅ **Classes & Functions**: Special highlighting for definitions and calls  

### Editor Features:

✅ Auto-closing brackets, quotes, parentheses  
✅ Code folding for functions and classes  
✅ Smart indentation  
✅ Comment toggling (`Ctrl+/`)  

---

## 📝 Example

```quartz
import system.io as io;
import system.math as math;

// Define a class
class Calculator {
    int result;
    
    fn add(a: int, b: int) -> int {
        return a + b;
    }
}

// Use it
let calc = new Calculator();
let sum = calc.add(10, 20);

io.println("Result: \{sum}");

// Control flow
if (sum > 25) {
    io.println("Large number!");
} else {
    io.println("Small number!");
}

// Exception handling
try {
    throw new ValueError("Test error");
} catch (ValueError e) {
    io.println("Caught: \{e.message}");
}
```

---

## 🧪 Test It

```bash
code /home/aranha/dev/quartz/examples/sample.qz
```

Or open any of your existing `.qz` files!

---

## 🎨 Customize Colors

Add to VS Code `settings.json`:

```json
{
  "editor.tokenColorCustomizations": {
    "textMateRules": [
      {
        "scope": "keyword.control.quartz",
        "settings": { 
          "foreground": "#C586C0",
          "fontStyle": "bold" 
        }
      }
    ]
  }
}
```

---

## 🔧 Manual Install

If the script doesn't work:

```bash
# Copy to extensions folder
cp -r /home/aranha/dev/quartz/quartz-vscode-extension \
      ~/.vscode/extensions/quartz-language-1.0.0

# Restart VS Code
```

---

## 📦 Create Installable Package

```bash
# Install packager
npm install -g @vscode/vsce

# Create .vsix file
cd /home/aranha/dev/quartz/quartz-vscode-extension
vsce package

# Install the .vsix
# In VS Code: Ctrl+Shift+P → "Install from VSIX..."
```

---

## ✅ Verify Installation

1. Open VS Code
2. Go to Extensions (`Ctrl+Shift+X`)
3. Search for "Quartz"
4. You should see "Quartz Language Support" installed

---

## 🐛 Troubleshooting

### Extension Not Loading?
```bash
# Check it's in the right place
ls ~/.vscode/extensions/quartz-language-*

# Should show the extension folder
```

### No Syntax Highlighting?
- Check file extension is `.qz` 
- Check language mode (bottom-right corner)
- Try: Click language → Select "Quartz"

### Colors Look Wrong?
- Some themes don't support all scopes
- Try a different color theme
- Or customize colors (see above)

---

## 📚 Documentation

- **[README.md](README.md)** - User guide
- **[INSTALL.md](INSTALL.md)** - Detailed installation
- **[DEVELOPER_GUIDE.md](DEVELOPER_GUIDE.md)** - For contributors
- **[PROJECT_INFO.md](PROJECT_INFO.md)** - Complete overview

---

## 🎯 File Structure

```
quartz-vscode-extension/
├── package.json                 # Extension manifest
├── language-configuration.json  # Brackets, indentation
├── syntaxes/
│   └── quartz.tmLanguage.json  # Syntax grammar
├── icons/
│   └── quartz-icon.svg         # Extension icon  
├── examples/
│   └── sample.qz               # Test file
└── *.md                        # Documentation
```

---

## 💡 Pro Tips

1. **Inspect Token Scopes**: `Ctrl+Shift+P` → "Developer: Inspect Editor Tokens and Scopes"
2. **Reload Window**: `Ctrl+R` after grammar changes
3. **Test in Dev Mode**: Open extension folder, press `F5`

---

**Happy coding with Quartz! 💎**

*Need help? Check the documentation files or open an issue.*
