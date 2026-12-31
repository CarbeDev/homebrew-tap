# Rendered from packaging/homebrew/btk.rb.template by scripts/render_homebrew_formula.sh.
# Platform validation status:
#   - Linux x86_64: build and full test suite passed in GitHub Actions CI (ubuntu-24.04); benchmarked locally.
#   - macOS Apple Silicon (darwin-arm64): build and full test suite passed in GitHub Actions CI (macos-15).
#   - Linux aarch64: build and full test suite passed in GitHub Actions CI (ubuntu-24.04-arm).
#   - Intel macOS (darwin-x86_64): unsupported by the pinned Blood toolchain.
class Btk < Formula
  desc "Blood Token Killer - fast, fail-closed CLI output compressor"
  homepage "https://github.com/CarbeDev/btk"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/CarbeDev/btk/releases/download/v#{version}/btk-#{version}-darwin-arm64.tar.gz"
      sha256 "8004615c4308fce1b168d4482cce48b8e544af9595df593e516bceb3e60d7bfa"
    end

    on_intel do
      odie "btk is not supported on Intel macOS (the Blood toolchain supports Apple Silicon only)."
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/CarbeDev/btk/releases/download/v#{version}/btk-#{version}-linux-x86_64.tar.gz"
      sha256 "1bdca912e08dccd1fe82bbfd6b296d24750b06c4ca74514d1f1ca669e0be8f7d"
    end

    on_arm do
      url "https://github.com/CarbeDev/btk/releases/download/v#{version}/btk-#{version}-linux-aarch64.tar.gz"
      sha256 "6ae5d7fef3395e0250ad59fb6226e50c7a6b77b00610c681256fa65b3ebd7507"
    end
  end

  def install
    bin.install "btk"
    doc.install "README.md", "LICENSE", "NOTICE", "licenses"
  end

  def caveats
    <<~EOS
      Platform status:
        - Linux x86_64, Linux aarch64, and macOS Apple Silicon (arm64): build and full test suite passed in GitHub Actions CI.
        - Benchmarks were measured on Linux x86_64 only.
        - On macOS, `ls -l` entries with `@` extended attributes safely pass through unchanged.
        - Intel macOS (x86_64): unsupported by the pinned Blood toolchain.
    EOS
  end

  test do
    assert_match "btk #{version}", shell_output("#{bin}/btk --version")
    assert_match "BTK", shell_output("#{bin}/btk --help")
    assert_equal "ok\n", shell_output("#{bin}/btk bypass echo ok")
  end
end
