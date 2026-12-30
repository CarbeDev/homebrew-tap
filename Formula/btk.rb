# Rendered from packaging/homebrew/btk.rb.template by scripts/render_homebrew_formula.sh.
# Platform validation status:
#   - Linux x86_64: build and full test suite passed in GitHub Actions CI (ubuntu-24.04); benchmarked locally.
#   - macOS Apple Silicon (darwin-arm64): build and full test suite passed in GitHub Actions CI (macos-15).
#   - Linux aarch64: build and full test suite passed in GitHub Actions CI (ubuntu-24.04-arm).
#   - Intel macOS (darwin-x86_64): unsupported by the pinned Blood toolchain.
class Btk < Formula
  desc "Blood Token Killer - fast, fail-closed CLI output compressor"
  homepage "https://github.com/CarbeDev/btk"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/CarbeDev/btk/releases/download/v#{version}/btk-#{version}-darwin-arm64.tar.gz"
      sha256 "355ac2fd861c3781c6a46dd448af65fd26d44ae8e51f372445d21c264041b84a"
    end

    on_intel do
      odie "btk is not supported on Intel macOS (the Blood toolchain supports Apple Silicon only)."
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/CarbeDev/btk/releases/download/v#{version}/btk-#{version}-linux-x86_64.tar.gz"
      sha256 "a4cd8d1e93492275def444f026717ffaa33a260b0068aaeac666b44d5e2c6be9"
    end

    on_arm do
      url "https://github.com/CarbeDev/btk/releases/download/v#{version}/btk-#{version}-linux-aarch64.tar.gz"
      sha256 "d10ddfaa39b4e38a027b846bcb9bfec73cea5b38211124825be745416bfdafbf"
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
