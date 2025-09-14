# Contributing to ParallelAgents Workflow

We love your input! We want to make contributing to ParallelAgents Workflow as easy and transparent as possible, whether it's:

- Reporting a bug
- Discussing the current state of the code
- Submitting a fix
- Proposing new features
- Becoming a maintainer

## Development Process

We use GitHub to host code, track issues and feature requests, and accept pull requests.

### Pull Request Process

1. Fork the repo and create your branch from `main`.
2. If you've added code that should be tested, add tests.
3. If you've changed APIs, update the documentation.
4. Ensure the test suite passes.
5. Make sure your code lints.
6. Issue that pull request!

### Branch Naming

- `feature/description` - for new features
- `fix/description` - for bug fixes
- `docs/description` - for documentation updates
- `refactor/description` - for code refactoring

## Coding Standards

### Shell Script Guidelines

1. **Use consistent formatting**:
   ```bash
   #!/usr/bin/env bash
   set -euo pipefail
   
   # Function names: lowercase with underscores
   function_name() {
       local param1="$1"
       local param2="${2:-default_value}"
       
       echo "Processing: $param1"
   }
   ```

2. **Error handling**:
   ```bash
   # Always check exit codes
   if ! command; then
       echo "Error: command failed" >&2
       exit 1
   fi
   
   # Use meaningful error messages
   error_exit() {
       echo "ERROR: $1" >&2
       exit "${2:-1}"
   }
   ```

3. **Documentation**:
   ```bash
   # Description of what the function does
   # Arguments:
   #   $1 - parameter description
   #   $2 - parameter description (optional)
   # Returns:
   #   0 - success
   #   1 - failure
   my_function() {
       # Implementation
   }
   ```

### Code Style

- Use 4 spaces for indentation
- Maximum line length: 100 characters
- Use descriptive variable names
- Quote variables: `"$variable"` not `$variable`
- Use `local` for function variables
- Prefer `[[ ]]` over `[ ]` for tests

### Testing

- Add tests for new functionality in `tests/` directory
- Use descriptive test names
- Test both success and failure cases
- Include edge cases in tests

Example test structure:
```bash
#!/usr/bin/env bash

# Test function name
test_parallel_agent_execution() {
    local result
    result=$(./parallelrequest.sh --test-mode)
    
    if [[ "$result" == "expected_output" ]]; then
        echo "PASS: parallel_agent_execution"
        return 0
    else
        echo "FAIL: parallel_agent_execution - got: $result"
        return 1
    fi
}
```

## Bug Reports

We use GitHub issues to track public bugs. Report a bug by [opening a new issue](https://github.com/your-username/parallel-agents-workflow/issues/new).

**Great Bug Reports** tend to have:

- A quick summary and/or background
- Steps to reproduce
  - Be specific!
  - Give sample code if you can
- What you expected would happen
- What actually happens
- Notes (possibly including why you think this might be happening, or stuff you tried that didn't work)

### Bug Report Template

```markdown
## Bug Description
A clear and concise description of what the bug is.

## Steps to Reproduce
1. Go to '...'
2. Click on '....'
3. Scroll down to '....'
4. See error

## Expected Behavior
A clear and concise description of what you expected to happen.

## Actual Behavior
A clear and concise description of what actually happened.

## Environment
- OS: [e.g. macOS 12.0, Ubuntu 20.04]
- Bash version: [e.g. 5.1.8]
- Script version: [e.g. v1.2.3]

## Additional Context
Add any other context about the problem here.
```

## Feature Requests

We welcome feature requests! Please provide:

- **Use case**: Describe the problem you're trying to solve
- **Proposed solution**: How you think it should work
- **Alternatives considered**: Other ways you've thought about solving this
- **Additional context**: Any other relevant information

## Documentation

Documentation improvements are always welcome! This includes:

- README updates
- Code comments
- Usage examples
- API documentation
- Troubleshooting guides

### Documentation Style

- Use clear, concise language
- Include code examples where helpful
- Keep formatting consistent
- Test all code examples

## Release Process

1. **Version Bumping**: Follow [Semantic Versioning](https://semver.org/)
   - MAJOR: Breaking changes
   - MINOR: New features, backward compatible
   - PATCH: Bug fixes, backward compatible

2. **Changelog**: Update CHANGELOG.md with:
   - New features
   - Bug fixes
   - Breaking changes
   - Known issues

3. **Testing**: Ensure all tests pass across supported platforms

4. **Tagging**: Create annotated git tags:
   ```bash
   git tag -a v1.2.3 -m "Release version 1.2.3"
   git push origin v1.2.3
   ```

## Community Guidelines

### Code of Conduct

- Be respectful and inclusive
- Welcome newcomers
- Give constructive feedback
- Help others learn

### Communication

- Use GitHub issues for bug reports and feature requests
- Use GitHub discussions for general questions
- Be patient with responses
- Provide clear, detailed information

## Getting Help

- 📚 Check the [documentation](README.md)
- 🔍 Search [existing issues](https://github.com/your-username/parallel-agents-workflow/issues)
- 💬 Start a [discussion](https://github.com/your-username/parallel-agents-workflow/discussions)
- 📧 Contact maintainers if needed

## License

By contributing, you agree that your contributions will be licensed under the same license as the project (MIT License).

## Recognition

Contributors will be recognized in:
- README.md contributors section
- Release notes for significant contributions
- Special recognition for major improvements

Thank you for contributing to ParallelAgents Workflow! 🚀