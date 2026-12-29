class Tandem < Formula
  desc "Small TypeScript-flavoured language that compiles to native code"
  homepage "https://github.com/Unanimous-Inc/tandem"
  version "4.13.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Unanimous-Inc/tandem/releases/download/v4.13.0/tandem-4.13.0-macos-arm64.tar.gz"
      sha256 "00cf2b8a6e9085999d2f64a4077c321dc81dab2aca4c20a61d900b61930c6ee5"
    end
    on_intel do
      url "https://github.com/Unanimous-Inc/tandem/releases/download/v4.13.0/tandem-4.13.0-macos-x86_64.tar.gz"
      sha256 "8a8924c14bd55e7e664c1e68befce2896bea0c9bef46490bff9cab841fc8eb55"
    end
  end

  # The compiler compiles its runtime on first use, from the sources in
  # runtime/, and it looks for them beside its own binary or in TANDEM_RUNTIME.
  # Both therefore live in libexec, and bin/tandem is a launcher that names
  # them: a symlink would not do, because macOS gives a running executable its
  # own path without following the symlink, so the compiler would look for a
  # runtime two directories from where it is.
  def install
    libexec.install "tandem"
    libexec.install "runtime"
    launcher = bin/"tandem"
    launcher.write <<~SH
      #!/bin/sh
      TANDEM_RUNTIME="#{libexec}/runtime"
      export TANDEM_RUNTIME
      exec "#{libexec}/tandem" "$@"
    SH
    launcher.chmod 0755
  end

  def caveats
    <<~EOS
      Compiling a program needs clang and its LLVM, which the Xcode command line
      tools provide:

        xcode-select --install
    EOS
  end

  test do
    assert_match "tandem #{version}", shell_output("#{bin}/tandem --version")
  end
end
