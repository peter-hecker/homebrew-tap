class Innc5 < Formula
  desc "Fast two-pane terminal file manager and interactive session workspace in Rust"
  homepage "https://peter-hecker.github.io/innc5/"
  version "0.10.0"

  on_macos do
    on_arm do
      url "https://github.com/peter-hecker/innc5/releases/download/v#{version}/innc5-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "760450a798b8adabb7cf6beeec7d3b29ba62f5383c1b0063773b98c65d06f38e"
    end
    on_intel do
      url "https://github.com/peter-hecker/innc5/releases/download/v#{version}/innc5-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "18134ae6453bcc9cf4a3b84c710882f1ff558d9413e574c189fe62506cf74dee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/peter-hecker/innc5/releases/download/v#{version}/innc5-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2a954df182db0a596dd31940c5d33ab8e5a533124318d195eef348e161f0cdac"
    end
    on_intel do
      url "https://github.com/peter-hecker/innc5/releases/download/v#{version}/innc5-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8c70a98791ca7d3cda8ae710d68a4d23292fef32be8e2abeb4a911df3a6842cc"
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
