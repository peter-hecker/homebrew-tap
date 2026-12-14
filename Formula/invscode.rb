class Invscode < Formula
  desc "Fast, lightweight terminal code editor (TUI) in Rust with VS Code ergonomics"
  homepage "https://github.com/peter-hecker/invscode"
  version "0.4.0"

  on_macos do
    on_arm do
      url "https://github.com/peter-hecker/invscode/releases/download/v#{version}/invscode-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "ad0d35505d5a6c00407a49d8e7288ec5f16f476f821a9d529a17c70b600ea114"
    end
    on_intel do
      url "https://github.com/peter-hecker/invscode/releases/download/v#{version}/invscode-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "6091b6fc6c838c7067d714bb383ef67fc23a98d466d24574c7bbc210e01c9b9c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/peter-hecker/invscode/releases/download/v#{version}/invscode-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0fe9ede4245d297b11175bacba5e8fd9a39d5945b9d652f660a6b214a4c3559d"
    end
    on_intel do
      url "https://github.com/peter-hecker/invscode/releases/download/v#{version}/invscode-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6bb0ca4769cca8ba7e0c89a7f066c541eb4f84cd59e3102df1b0706811f114eb"
    end
  end

  def install
    bin.install "invscode"
  end

  test do
    assert_match "invscode", shell_output("#{bin}/invscode --version")
  end
end
