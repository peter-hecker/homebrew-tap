class Invscode < Formula
  desc "Fast, lightweight terminal code editor (TUI) in Rust with VS Code ergonomics"
  homepage "https://peter-hecker.github.io/invscode/"
  version "0.5.0"

  on_macos do
    on_arm do
      url "https://github.com/peter-hecker/invscode/releases/download/v#{version}/invscode-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "df36ce5c9367abe94b8496bc312a81ce87dfcac70106babd59b1f7a4f8e6ab09"
    end
    on_intel do
      url "https://github.com/peter-hecker/invscode/releases/download/v#{version}/invscode-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "572e9cddfb3e2117325fc2be5dab9a7a6098aa52d8d7e1098ffc6af8f211aa6e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/peter-hecker/invscode/releases/download/v#{version}/invscode-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a142633344ece13bfb3e38cda83a408d71d786547077d558320fba3bc5c8a31f"
    end
    on_intel do
      url "https://github.com/peter-hecker/invscode/releases/download/v#{version}/invscode-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "23f0b3cb812b2124b9bca01d45d0989980c3d228cc8a680caa5ba20f35d12727"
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
