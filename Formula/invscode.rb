class Invscode < Formula
  desc "Fast, lightweight terminal code editor (TUI) in Rust with VS Code ergonomics"
  homepage "https://peter-hecker.github.io/invscode/"
  version "0.7.0"

  on_macos do
    on_arm do
      url "https://github.com/peter-hecker/invscode/releases/download/v#{version}/invscode-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "aae0b44ba8003a5eed606d06b7a8755c8a2441985ad310bdcb94126644f217be"
    end
    on_intel do
      url "https://github.com/peter-hecker/invscode/releases/download/v#{version}/invscode-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "ea0a5159793014ffd3ba6e2b7ef3866b57a49794c5c08a7f1e549ebb4a9b1ebd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/peter-hecker/invscode/releases/download/v#{version}/invscode-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ace17e4478518012b5d6d01eac14ad2a54738f2438fb7319d26cbd5e06edfb2d"
    end
    on_intel do
      url "https://github.com/peter-hecker/invscode/releases/download/v#{version}/invscode-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "981c57ec01c1b3d63543fb951ec97efe80d295744a3d52b149032c03b2f7ea47"
    end
  end

  def install
    bin.install "invscode"
    man1.install "invscode.1" if File.exist?("invscode.1")
  end

  test do
    assert_match "invscode", shell_output("#{bin}/invscode --version")
  end
end
