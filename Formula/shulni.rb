class Shulni < Formula
  desc "Shulni systems programming language compiler, LSP, and C11 bridge"
  homepage "https://shulni.dev"
  version "0.0.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/SharbhDev/shulni/releases/download/v0.0.1/shulni-v0.0.1-aarch64-apple-darwin.tar.gz"
      sha256 "94ac5fc52bc1fef7f64fbeaf08381bcfb7436cc350e38ce64d959107fbd06d36"
    end
    on_intel do
      url "https://github.com/SharbhDev/shulni/releases/download/v0.0.1/shulni-v0.0.1-x86_64-apple-darwin.tar.gz"
      sha256 "3b3d5b01348c37c70ed07adad56c6a4c21fbcc993fec39821af545e4af7b3d04"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/SharbhDev/shulni/releases/download/v0.0.1/shulni-v0.0.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bce1f08332e65af938249385b78042308f9ce1920b1ead1d822ab8ae858fb5c6"
    end
    on_intel do
      url "https://github.com/SharbhDev/shulni/releases/download/v0.0.1/shulni-v0.0.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "af6ca97da2bdaf0f069be25bb8a5471b36d89c4b8ca66db04c054700c37992b4"
    end
  end

  def install
    bin.install "bin/srx-sn", "bin/sn-lsp", "bin/sn-bridge", "bin/sn-reg"
    (share/"shulni").install "share/shulni/stdlib" if (buildpath/"share/shulni/stdlib").directory?
    doc.install "LICENSE", "NOTICE", "README.md"
  end

  test do
    system bin/"srx-sn", "--help"
    system bin/"sn-lsp", "--version"
    system bin/"sn-bridge", "--version"
    system bin/"sn-reg", "--version"
  end
end
