class Invscode < Formula
  desc "Fast, lightweight terminal code editor (TUI) in Rust with VS Code ergonomics"
  homepage "https://github.com/peter-hecker/invscode"
  version "0.3.0"

  on_macos do
    on_arm do
      url "https://github.com/peter-hecker/invscode/releases/download/v#{version}/invscode-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "d35a74a76934c9da49b808f9f6e4ad199398c11f6c16cb2269ae74d8e31bab19"
    end
    on_intel do
      url "https://github.com/peter-hecker/invscode/releases/download/v#{version}/invscode-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "0b7f4987d2c1f715f0388369d9f888f2a31a5eb6d423896fc7d755fe23a9b2b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/peter-hecker/invscode/releases/download/v#{version}/invscode-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cc97439c09eda981b508ebe3e9d5de8c4b17f0fcdf5960544beccfd6464a4555"
    end
    on_intel do
      url "https://github.com/peter-hecker/invscode/releases/download/v#{version}/invscode-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "50a4d9517aeefccf316cef183b62e2e64e126032bbc96248982fb9716fd18e94"
    end
  end

  def install
    bin.install "invscode"
  end

  test do
    assert_match "invscode", shell_output("#{bin}/invscode --version")
  end
end
