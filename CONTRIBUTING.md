# Contributing

Thank you for helping to improve KeyNest.

## Principles

- **Security first.** Vault data, passwords and keys stay on the device. Store secrets as `ProtectedValue` and never log them.
- **Test every change.** Each fix or feature comes with a unit or widget test.
- **Keep every platform working.** Shared code runs on mobile, desktop and web.

## Workflow

1. Fork the repository and [set up your environment](docs/developer-guide/development.md).
2. Create a branch from `main`.
3. Make the change and run the checks in `keynest/`:

   ```bash
   dart format lib test
   flutter analyze
   flutter test
   ```

4. Commit with a [conventional](https://www.conventionalcommits.org) message, for example `fix: handle WebDAV timeout`.
5. Open a pull request against `main`. Describe the problem, the solution and how you tested it. Add screenshots for visible changes.

## Issues

Search the [existing issues](https://github.com/MoshiNop/KeyNest/issues) before you open a new one. Never attach a real vault, password or key file.

Do not report vulnerabilities in public issues. Follow the [security policy](SECURITY.md).
