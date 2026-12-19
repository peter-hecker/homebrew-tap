class Invscode < Formula
  desc "Fast, lightweight terminal code editor (TUI) in Rust with VS Code ergonomics"
  homepage "https://peter-hecker.github.io/invscode/"
  version "0.6.0"

  on_macos do
    on_arm do
      url "https://github.com/peter-hecker/invscode/releases/download/v#{version}/invscode-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "eaeb8f070ce5317a00ee90d7a7b35fec5760ebe56e9c135f8eef6ef160c484c4"
    end
    on_intel do
      url "https://github.com/peter-hecker/invscode/releases/download/v#{version}/invscode-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "422ad084dcf32d9eb764eed793482039a0409731d9cbe0d5629d6d7881b60ea4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/peter-hecker/invscode/releases/download/v#{version}/invscode-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0a8f7bc1da4859a3e4947a6cd54c65b0615c59ebba606257a0faae63479e1b3d"
    end
    on_intel do
      url "https://github.com/peter-hecker/invscode/releases/download/v#{version}/invscode-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "15bb2bf548ef3686cfd27d1eb77ac0708e823bf8989ec1aba6cb988f363113d6"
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
