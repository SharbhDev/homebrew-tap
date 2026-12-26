cask "font-sharbh-nerd-font" do
  version "0.0.1"
  sha256 "2303423ecb742121e36967ad715b78c8c1b12dc5fb27efc7eab656ae5a0b72b8"

  url "https://github.com/SharbhDev/sharbh/releases/download/v0.0.1-r2/sharbh-fonts-v0.0.1.tar.gz",
      verified: "github.com/SharbhDev/sharbh/"
  name "Sharbh Nerd Font"
  desc "Clean-room Apache-2.0 Nerd Font suite for Sharbh (Normal, Mono, Strict Mono, Symbols)"
  homepage "https://sharbh.dev"

  font "SharbhNerdFont-Regular.ttf"
  font "SharbhNerdFont-Bold.ttf"
  font "SharbhNerdFont-Italic.ttf"
  font "SharbhNerdFont-BoldItalic.ttf"
  font "SharbhMonoNerdFont-Regular.ttf"
  font "SharbhMonoNerdFont-Bold.ttf"
  font "SharbhMonoNerdFont-Italic.ttf"
  font "SharbhMonoNerdFont-BoldItalic.ttf"
  font "SharbhMonoNerdFontMono-Regular.ttf"
  font "SharbhMonoNerdFontMono-Bold.ttf"
  font "SharbhMonoNerdFontMono-Italic.ttf"
  font "SharbhMonoNerdFontMono-BoldItalic.ttf"
  font "SharbhSymbolsNerdFont-Regular.ttf"
  font "SharbhSymbolsNerdFontMono-Regular.ttf"
end
