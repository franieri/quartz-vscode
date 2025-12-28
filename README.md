# Quartz Language Support for VS Code

This extension provides syntax highlighting and language support for the Quartz programming language (.qz files).

## Features

- **Syntax Highlighting**: Full syntax highlighting for Quartz language constructs
- **Auto-completion**: Bracket and quote pairing
- **Comment Support**: Line comments (`//`) and block comments (`/* */`)
- **Code Folding**: Support for code folding in functions and classes

## Supported Language Features

### Keywords
- Control flow: `if`, `else`, `while`, `for`, `do`, `break`, `continue`, `return`
- Exception handling: `try`, `catch`, `finally`, `throw`
- Declarations: `class`, `fn`, `let`, `const`, `var`, `import`, `as`, `new`

### Types
- Primitive types: `int`, `string`, `bool`, `double`, `float`, `void`, `any`, `null`
- Custom types and classes

### Operators
- Arithmetic: `+`, `-`, `*`, `/`, `%`, `++`, `--`, `+=`, `-=`, `*=`, `/=`, `%=`
- Comparison: `==`, `!=`, `<`, `>`, `<=`, `>=`
- Logical: `&&`, `||`, `!`
- Arrow: `->`

### String Interpolation
Supports string interpolation with `\\{expression}` syntax inside double-quoted strings.

### Comments
- Line comments: `// comment`
- Block comments: `/* comment */`

## Installation

### From Source

1. Copy the extension folder to your VS Code extensions directory:
   - **Linux/macOS**: `~/.vscode/extensions/`
   - **Windows**: `%USERPROFILE%\\.vscode\\extensions\\`

2. Restart VS Code

### From VSIX

1. Package the extension:
   ```bash
   npm install -g @vscode/vsce
   vsce package
   ```

2. Install the `.vsix` file:
   - Open VS Code
   - Go to Extensions view (Ctrl+Shift+X)
   - Click on "..." menu and select "Install from VSIX..."
   - Select the generated `.vsix` file

## Usage

Once installed, the extension will automatically activate for `.qz` and `.qzb` files. You'll see syntax highlighting applied immediately when you open Quartz source files.

## Example

```quartz
import system.io as io;
import system.math as math;

// Define a class
class Calculator {
    int result;
    
    fn add(a: int, b: int) -> int {
        result = a + b;
        return result;
    }
}

// Create an instance
let calc = new Calculator();
let sum = calc.add(10, 20);

io.println("Result: \\{sum}");
```

## Configuration

No additional configuration is required. The extension works out of the box.

## Known Issues

None at the moment. Please report issues on the GitHub repository.

## Release Notes

### 1.0.0

Initial release with:
- Complete syntax highlighting
- Auto-closing pairs
- Comment support
- Code folding
- String interpolation highlighting

## Contributing

Contributions are welcome! Please feel free to submit pull requests or open issues.

## License

MIT License - see LICENSE file for details
