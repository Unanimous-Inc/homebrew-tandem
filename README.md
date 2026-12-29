# Tandem

Homebrew tap for [Tandem](https://github.com/Unanimous-Inc/tandem), a small
TypeScript-flavoured language that compiles to native code.

```sh
brew install unanimous-inc/tandem/tandem
```

One formula, two branches: Apple silicon takes the arm64 tarball and Intel takes
the x86-64 one from the same release. The formula tracks the latest release;
Tandem is rolling release (no LTS), so the latest is the only supported
version. Compiling a program needs clang, which the Xcode command line tools
provide (`xcode-select --install`).

On Linux, use the release's `install.sh`, the AppImage or the `.deb` instead.
