class Tandem < Formula
  desc "Language that compiles to native code through LLVM"
  homepage "https://github.com/Unanimous-Inc/tandem"
  version "4.12.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Unanimous-Inc/tandem/releases/download/v4.12.1/tandem-4.12.1-macos-arm64.tar.gz"
      sha256 "ad1e56679b6eecde50fd76fca1bffc1abd244f865fd6e9381239f7cd3a1e5f7d"
    end
    on_intel do
      url "https://github.com/Unanimous-Inc/tandem/releases/download/v4.12.1/tandem-4.12.1-macos-x86_64.tar.gz"
      sha256 "591a699f11ea81ad6c06d32c7634e75984c595652b01d321f45a7ad3e70b7d72"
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
