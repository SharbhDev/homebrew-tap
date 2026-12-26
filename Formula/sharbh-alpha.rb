class SharbhAlpha < Formula
  desc "Modular pure-Rust Agentic Development Environment (CLI and TUI)"
  homepage "https://sharbh.dev"
  version "0.0.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/SharbhDev/sharbh/releases/download/v0.0.1-r2/sharbh-cli-v0.0.1-aarch64-apple-darwin.tar.gz"
      sha256 "f143ca388352c842c4d4b6a1622431016adfd183fb7f1cc927d2b30735bb746a"
    end
    on_intel do
      url "https://github.com/SharbhDev/sharbh/releases/download/v0.0.1-r2/sharbh-cli-v0.0.1-x86_64-apple-darwin.tar.gz"
      sha256 "2a5d06c8d30db2c05f3ad2ba9357a970462e61462b1818f4c84d02cc68d2906b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/SharbhDev/sharbh/releases/download/v0.0.1-r2/sharbh-cli-v0.0.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a4999e5fe1276d38d7d84fb001c9dbfb42143efb683b92fb7351424517d88573"
    end
    on_intel do
      url "https://github.com/SharbhDev/sharbh/releases/download/v0.0.1-r2/sharbh-cli-v0.0.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1ba10053350027c7ac1261f50e8e28a46bbf546dddd2d5eae3c32478466e90ad"
    end
  end

  def install
    bin.install "bin/srx"
    (libexec/"sharbh").install Dir["libexec/sharbh/*"]
    doc.install "LICENSE", "NOTICE", "README.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/srx --version")
    assert_predicate libexec/"sharbh/srxd", :executable?
  end
end
