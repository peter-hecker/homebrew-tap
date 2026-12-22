class Invscode < Formula
  desc "Fast, lightweight terminal code editor (TUI) in Rust with VS Code ergonomics"
  homepage "https://peter-hecker.github.io/invscode/"
  version "0.8.0"

  on_macos do
    on_arm do
      url "https://github.com/peter-hecker/invscode/releases/download/v#{version}/invscode-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "3cacf5a387a6602caaf5edca70c3c1edd5294a1ff25804c6be4ca496b40d4472"
    end
    on_intel do
      url "https://github.com/peter-hecker/invscode/releases/download/v#{version}/invscode-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "90b2fc445599a6054a191054491950ef4054d48a04c0ebee381afbce502ebd58"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/peter-hecker/invscode/releases/download/v#{version}/invscode-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d7c6cdac7ad41300ef691a7340e376964f60137b0548a536b719bb1092f07ff2"
    end
    on_intel do
      url "https://github.com/peter-hecker/invscode/releases/download/v#{version}/invscode-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e94f65fff57f0be24d0aaf23e0e7e1051492268840efbcc9436350e08159ee66"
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
