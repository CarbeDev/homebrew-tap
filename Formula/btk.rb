# Rendered from packaging/homebrew/btk.rb.template by scripts/render_homebrew_formula.sh.
# Platform validation status:
#   - Linux x86_64: build and full test suite passed in GitHub Actions CI (ubuntu-24.04); benchmarked locally.
#   - macOS Apple Silicon (darwin-arm64): build and full test suite passed in GitHub Actions CI (macos-15).
#   - Linux aarch64: build and full test suite passed in GitHub Actions CI (ubuntu-24.04-arm).
#   - Intel macOS (darwin-x86_64): unsupported by the pinned Blood toolchain.
class Btk < Formula
  desc "Blood Token Killer - fast, fail-closed CLI output compressor"
  homepage "https://github.com/CarbeDev/btk"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/CarbeDev/btk/releases/download/v#{version}/btk-#{version}-darwin-arm64.tar.gz"
      sha256 "117147ed586899c42dc91eae0a3218af8d28669f3ab806eee6605078de1e551a"
    end

    on_intel do
      odie "btk is not supported on Intel macOS (the Blood toolchain supports Apple Silicon only)."
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/CarbeDev/btk/releases/download/v#{version}/btk-#{version}-linux-x86_64.tar.gz"
      sha256 "f9019af7dfb71c5bb768497ca7bad5b284c3e9f4da88e20f2275780aa22d1cd2"
    end

    on_arm do
      url "https://github.com/CarbeDev/btk/releases/download/v#{version}/btk-#{version}-linux-aarch64.tar.gz"
      sha256 "80b23d94689e98fa67caa513da753a884cb63fcb829734c79e56c13539954ce1"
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
