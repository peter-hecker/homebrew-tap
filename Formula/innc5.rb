class Innc5 < Formula
  desc "Fast two-pane terminal file manager and interactive session workspace in Rust"
  homepage "https://peter-hecker.github.io/innc5/"
  license :cannot_represent
  version "0.11.0"

  on_macos do
    on_arm do
      url "https://github.com/peter-hecker/innc5/releases/download/v#{version}/innc5-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "b21f5fb65ec50aa4bca8cbdd3ac9ea45b5e5b22ab19a4b3e85f1d43d7195f3a8"
    end
    on_intel do
      url "https://github.com/peter-hecker/innc5/releases/download/v#{version}/innc5-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "69cb90788ec1112cbc5964d54c9aee3a7d74753c4229460b33d56137e1c52b3a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/peter-hecker/innc5/releases/download/v#{version}/innc5-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6f40f4b7513c7f71826f62cec6970771c6209c56069a40518eae483913a16f5a"
    end
    on_intel do
      url "https://github.com/peter-hecker/innc5/releases/download/v#{version}/innc5-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "201a114c56d44756aa665533bc0c0f7d12adb94fa1e6d39e0c0ae4522abebf1c"
    end
  end

  def install
    bin.install "innc5"
    man1.install "innc5.1" if File.exist?("innc5.1")
  end

  test do
    assert_match "innc5", shell_output("#{bin}/innc5 --version")
  end
end
