# Quartz VS Code Extension - Developer Guide

## Architecture

### Extension Structure

The extension follows VS Code's standard language extension pattern:

```
Extension Entry (package.json)
    ↓
Language Configuration (language-configuration.json)
    ↓
TextMate Grammar (quartz.tmLanguage.json)
    ↓
Syntax Highlighting in Editor
```

## Grammar File Deep Dive

### Pattern Matching Priority

Patterns in `quartz.tmLanguage.json` are evaluated in order:

1. **Comments** - Matched first to prevent false positives
2. **Strings** - Including escape sequences and interpolation
3. **Keywords** - Language reserved words
4. **Types** - Primitive and custom types
5. **Constants** - true, false, null, etc.
6. **Operators** - Arithmetic, logical, comparison
7. **Numbers** - Various formats
8. **Functions** - Definitions and calls
9. **Classes** - Definitions and instantiation
10. **Variables** - Generic identifiers
11. **Punctuation** - Delimiters and separators

### String Interpolation

The extension handles Quartz's string interpolation syntax `\{expr}`:

```json
{
  "name": "meta.embedded.line.quartz",
  "begin": "\\\\\\{",
  "end": "\\}",
  "patterns": [
    { "include": "$self" }
  ]
}
```

This recursively includes the entire grammar within interpolations, allowing:
```quartz
"Value: \{calc.add(x, y)}"  // Full expressions work
```

### Custom Scopes

Standard TextMate scopes used:

| Scope | Usage | Example |
|-------|-------|---------|
| `keyword.control` | Flow control | `if`, `while`, `return` |
| `keyword.other` | Other keywords | `import`, `class`, `fn` |
| `storage.type` | Data types | `int`, `string`, `bool` |
| `entity.name.function` | Function names | `add`, `calculate` |
| `entity.name.type.class` | Class names | `Calculator`, `User` |
| `string.quoted` | String literals | `"hello"`, `'world'` |
| `comment.line` | Line comments | `// comment` |
| `constant.numeric` | Numbers | `42`, `3.14`, `0xFF` |
| `constant.language` | Language constants | `true`, `false`, `null` |
| `keyword.operator` | Operators | `+`, `==`, `&&` |

## Testing

### Manual Testing

1. **Open Extension Development Host:**
   ```
   F5 in VS Code with extension folder open
   ```

2. **Test Cases:**
   - Keywords appear in correct color
   - Strings handle escape sequences
   - String interpolation is highlighted
   - Comments are distinguished
   - Function/class names are emphasized
   - Operators are visible
   - Numbers in all formats work

3. **Test Files:**
   - Use `examples/sample.qz`
   - Use actual Quartz project files

### Automated Testing (Future)

Could add:
- VS Code extension test suite
- Grammar unit tests
- Snapshot testing for syntax highlighting

## Debugging

### Enable TextMate Debug

1. Open Command Palette (`Ctrl+Shift+P`)
2. Run "Developer: Inspect Editor Tokens and Scopes"
3. Click on any token to see applied scopes

### Common Issues

**Problem:** Syntax not highlighting
- Check file extension is `.qz`
- Verify language mode (bottom-right)
- Reload window (`Ctrl+R`)

**Problem:** Wrong colors
- Check your color theme
- View token scopes with inspector
- Verify grammar rule priority

**Problem:** String interpolation not working
- Check escape sequence: `\{` not `{`
- Verify the pattern in grammar
- Test with simple expression first

## Extending the Grammar

### Adding New Keywords

Edit `syntaxes/quartz.tmLanguage.json`:

```json
{
  "name": "keyword.control.quartz",
  "match": "\\b(if|else|while|NEW_KEYWORD)\\b"
}
```

### Adding New Operators

```json
{
  "name": "keyword.operator.custom.quartz",
  "match": "(\\?\\?|\\?\\.)"  // Null coalescing, optional chaining
}
```

### Adding New Types

```json
{
  "name": "storage.type.primitive.quartz",
  "match": "\\b(int|string|NEW_TYPE)\\b"
}
```

## Publishing

### To VS Code Marketplace

1. Create publisher account at https://marketplace.visualstudio.com

2. Update package.json:
   ```json
   {
     "publisher": "your-publisher-name",
     "repository": {
       "type": "git",
       "url": "https://github.com/yourusername/quartz-vscode"
     }
   }
   ```

3. Package and publish:
   ```bash
   vsce package
   vsce publish
   ```

### To Open VSX (for VSCodium, etc.)

```bash
npx ovsx publish quartz-language-1.0.0.vsix -p YOUR_TOKEN
```

## Version Management

### Semantic Versioning

- **1.0.0** - Initial release
- **1.0.x** - Bug fixes
- **1.x.0** - New features (backward compatible)
- **x.0.0** - Breaking changes

### Release Checklist

- [ ] Update version in package.json
- [ ] Update CHANGELOG.md
- [ ] Test with sample files
- [ ] Package with `vsce package`
- [ ] Test .vsix installation
- [ ] Create git tag
- [ ] Publish to marketplace

## Performance Considerations

### Grammar Optimization

1. **Specific patterns first:** Match specific patterns before generic ones
2. **Avoid backtracking:** Use atomic groups when possible
3. **Limit lookahead/behind:** These can be expensive
4. **Cache includes:** The `$self` include is cached by VS Code

### File Size

- Keep grammar file under 100KB
- Minimize regex complexity
- Use includes for repeated patterns

## Integration with Other Extensions

### Language Server Protocol (Future)

Could add:
- **Autocomplete** - Suggest Quartz keywords and functions
- **Go to Definition** - Navigate to class/function definitions
- **Hover Information** - Show documentation on hover
- **Diagnostics** - Show errors and warnings
- **Formatting** - Auto-format Quartz code

### Snippets (Future)

Add to `package.json`:
```json
"contributes": {
  "snippets": [
    {
      "language": "quartz",
      "path": "./snippets/quartz.json"
    }
  ]
}
```

## Resources

### Documentation
- [VS Code Language Extensions](https://code.visualstudio.com/api/language-extensions/overview)
- [TextMate Grammar](https://macromates.com/manual/en/language_grammars)
- [Scope Naming](https://www.sublimetext.com/docs/scope_naming.html)

### Tools
- [TextMate Grammar Inspector](https://marketplace.visualstudio.com/items?itemName=Tyriar.vscode-terminal-here)
- [vsce](https://github.com/microsoft/vscode-vsce) - Extension packager
- [yo code](https://github.com/microsoft/vscode-generator-code) - Extension generator

## Contributing

### Code Style

- Use 2-space indentation in JSON
- Sort patterns by specificity
- Comment complex regex patterns
- Group related patterns together

### Pull Request Process

1. Fork the repository
2. Create feature branch
3. Make changes with tests
4. Update documentation
5. Submit PR with description

## Maintenance

### Regular Updates

- Monitor Quartz language changes
- Add new keywords/features
- Fix reported bugs
- Update dependencies
- Test with new VS Code versions

### Community Feedback

- Monitor GitHub issues
- Respond to marketplace reviews
- Update based on user requests
- Maintain compatibility

---

**Happy developing! 💎✨**
