class PrangriAlpha < Formula
  desc "Prangri pure-Rust GUI toolkit, SBC renderer, and C11 ABI headers"
  homepage "https://prangri.dev"
  version "0.0.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/SharbhDev/prangri/releases/download/v0.0.1-r3/prangri-v0.0.1-aarch64-apple-darwin.tar.gz"
      sha256 "5745cc0d82e319015e1514582655d71e23b72e52732d8748998e023846b623b3"
    end
    on_intel do
      url "https://github.com/SharbhDev/prangri/releases/download/v0.0.1-r3/prangri-v0.0.1-x86_64-apple-darwin.tar.gz"
      sha256 "38ff6f9474fb8470b9be4df2190ffa51afc9f8d2ff53561d17759f046ee723c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/SharbhDev/prangri/releases/download/v0.0.1-r3/prangri-v0.0.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ee28c6b2cbe9ccfaf3cbab8d7a9c283536800ee05d0b1e7fac2722198d678670"
    end
    on_intel do
      url "https://github.com/SharbhDev/prangri/releases/download/v0.0.1-r3/prangri-v0.0.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cc02ff2cb84de4e1adf4477dbdbdb2763d666ac0abdb2b4cb74a0e1d4db019a0"
    end
  end

  def install
    bin.install "bin/srx-sbc", "bin/srx-gui"
    (include/"prangri").install Dir["include/prangri/*.h"]
    doc.install "LICENSE", "NOTICE", "README.md"
  end

  test do
    system bin/"srx-sbc", "--version"
    system bin/"srx-gui", "--version"
  end
end
