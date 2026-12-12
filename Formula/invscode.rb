class Invscode < Formula
  desc "Fast, lightweight terminal code editor (TUI) in Rust with VS Code ergonomics"
  homepage "https://github.com/peter-hecker/invscode"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/peter-hecker/invscode/releases/download/v#{version}/invscode-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "41d0bb8615fffd846f64c7a8ea2b7adac2a507aea8ee51598c318860a347e1eb"
    end
    on_intel do
      url "https://github.com/peter-hecker/invscode/releases/download/v#{version}/invscode-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "cfce555253219b159026e440294830ce557f3f95a31f932fefa0020b1af2a990"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/peter-hecker/invscode/releases/download/v#{version}/invscode-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6a5e13c49a57a43ccf4be0a66a48c7a5fb7504b9e34c48906d2d4d70e77ca4bd"
    end
    on_intel do
      url "https://github.com/peter-hecker/invscode/releases/download/v#{version}/invscode-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bf0105c753fbdcc095b3afdfd4325169e884854407912debd38ea9e1343453ef"
    end
  end

  def install
    bin.install "invscode"
  end

  test do
    assert_match "invscode", shell_output("#{bin}/invscode --version")
  end
end
