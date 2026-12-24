class Invscode < Formula
  desc "Fast, lightweight terminal code editor (TUI) in Rust with VS Code ergonomics"
  homepage "https://peter-hecker.github.io/invscode/"
  version "0.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/peter-hecker/invscode/releases/download/v#{version}/invscode-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "9ebc5bc08f0e6821070cedbae54b7202443de28a43425ce7bc6c2972312c11ce"
    end
    on_intel do
      url "https://github.com/peter-hecker/invscode/releases/download/v#{version}/invscode-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "8051bf102d0dc92c2a6a8e6e04d83373745a331de8f93c5b753a1d62d49b2fac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/peter-hecker/invscode/releases/download/v#{version}/invscode-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d47235df9e1695a9b509371ae533212467b31d294d241d02f2396a2ba6c51d56"
    end
    on_intel do
      url "https://github.com/peter-hecker/invscode/releases/download/v#{version}/invscode-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "031197e3629a733712048a017fe5ec3eee089c0b26f85317ad48ebf1bd0f43c6"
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
