# GitHub Copilot Instructions for Go Repository

This repository contains the source code for the Go programming language implementation. When working on this codebase, please follow these guidelines to ensure consistency with the project's standards and practices.

## Project Structure

- `src/` - Core Go standard library packages and runtime
- `cmd/` - Go command-line tools (go, gofmt, etc.)
- `test/` - Test files for the Go language and compiler
- `api/` - API compatibility tracking files
- `doc/` - Documentation and release notes
- `misc/` - Miscellaneous supporting files

## Coding Standards

### Go Code Style

1. **Follow established Go conventions:**
   - Use gofmt formatting (2-space indentation, no tabs except where required)
   - Use meaningful, descriptive names
   - Keep functions focused and reasonably sized
   - Write clear, concise comments

2. **File headers:**
   - Always include the standard copyright header:
     ```go
     // Copyright YYYY The Go Authors. All rights reserved.
     // Use of this source code is governed by a BSD-style
     // license that can be found in the LICENSE file.
     ```

3. **Package documentation:**
   - Include package-level documentation in `doc.go` files when appropriate
   - Use complete sentences in comments
   - Start comments with the name of the item being documented

### Error Handling

- Use idiomatic Go error handling patterns
- Return errors as the last return value
- Check errors explicitly; don't ignore them
- Use `fmt.Errorf` for wrapping errors with context

### Testing

1. **Test files:**
   - Place tests in `*_test.go` files
   - Use table-driven tests when appropriate
   - Include both positive and negative test cases

2. **Test naming:**
   - Use `TestFunctionName` pattern for test functions
   - Use `BenchmarkFunctionName` for benchmark tests
   - Use `ExampleFunctionName` for example tests

3. **Test execution:**
   - Run tests with `go test`
   - Use `go test -bench=.` for benchmarks
   - Use build tags like `//go:build !race` when needed

## Build and Development

### Building Go

- Use `src/make.bash` (Unix) or `src/make.bat` (Windows) to build Go from source
- Set appropriate environment variables (GOOS, GOARCH) for cross-compilation
- Run `src/all.bash` to build and test everything

### Testing

- Run `src/run.bash` to execute the main test suite
- Use `src/race.bash` for race detection tests
- Test specific packages with `go test ./src/package_name`

## Contribution Guidelines

1. **Before making changes:**
   - Read the contribution guidelines at https://go.dev/doc/contribute
   - Check if your change requires a proposal
   - Look for existing issues or discussions

2. **Code changes:**
   - Make minimal, focused changes
   - Preserve existing behavior unless explicitly changing it
   - Update documentation when adding new features
   - Add tests for new functionality

3. **Performance considerations:**
   - Be mindful of memory allocations in hot paths
   - Consider the impact on compile time and binary size
   - Use benchmarks to validate performance changes

## Specific Areas

### Runtime and Compiler

- Changes to runtime (`src/runtime/`) require extra care
- Compiler changes (`src/cmd/compile/`) may affect language semantics
- Low-level code may use `unsafe` package and assembly

### Standard Library

- Maintain backward compatibility
- Follow established patterns within each package
- Consider API design carefully for new public interfaces
- Update API tracking files in `api/` for new public APIs

### Tools

- Command-line tools should follow Unix conventions
- Maintain consistent flag naming and behavior
- Include appropriate help text and examples

## Security

- Be extra careful with code that handles untrusted input
- Report security issues to security@golang.org
- Review crypto and security-related changes thoroughly

## Documentation

- Update relevant documentation in `doc/` for language changes
- Add release notes to `doc/next/` during development cycles
- Keep API documentation up to date

## Common Pitfalls to Avoid

1. Don't break the build on supported platforms
2. Don't change public APIs without proper proposal process
3. Don't ignore test failures
4. Don't add unnecessary dependencies
5. Don't copy code from other projects without proper licensing

## Helpful Commands

```bash
# Build Go from source
cd src && ./make.bash

# Run all tests
cd src && ./all.bash

# Test specific package
go test ./src/fmt

# Format code
gofmt -w file.go

# Check for common issues
go vet ./...
```

Remember: This is the Go language implementation itself. Changes here affect all Go users worldwide, so take extra care to ensure correctness, performance, and backward compatibility.