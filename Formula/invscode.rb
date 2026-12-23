class Invscode < Formula
  desc "Fast, lightweight terminal code editor (TUI) in Rust with VS Code ergonomics"
  homepage "https://peter-hecker.github.io/invscode/"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/peter-hecker/invscode/releases/download/v#{version}/invscode-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "4697e8bdc62c6e259d0abe00cc344c245c6297474059ed9b83f77980837505d5"
    end
    on_intel do
      url "https://github.com/peter-hecker/invscode/releases/download/v#{version}/invscode-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "fbc42803902b8b16299e20a3c5d8f7066a09959986c2fb02435ae6d8ad34f49f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/peter-hecker/invscode/releases/download/v#{version}/invscode-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6fe6c44b8a16b1684b9046e0d02f983b00aa33f79d6a94ea5238f5754607e249"
    end
    on_intel do
      url "https://github.com/peter-hecker/invscode/releases/download/v#{version}/invscode-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c0d306cdae28857cbdeea2de2b0733b00b8d2f98f789e8daa18db5477acd1d08"
    end
  end

  def install
    bin.install "invscode"
    man1.install "invscode.1" if File.exist?("invscode.1")
    # LICENSE is installed by Homebrew itself; the notices of the linked crates are not.
    doc.install "THIRD-PARTY-LICENSES.html" if File.exist?("THIRD-PARTY-LICENSES.html")
  end

  test do
    assert_match "invscode", shell_output("#{bin}/invscode --version")
  end
end
