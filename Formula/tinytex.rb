class Tinytex < Formula
  desc "Lightweight, portable LaTeX distribution based on TeX Live"
  homepage "https://yihui.org/tinytex/"
  url "https://github.com/rstudio/tinytex-releases/releases/download/v2026.12.04/TinyTeX-darwin-v2026.12.04.tar.xz"
  version "2026.12.04"
  sha256 "c6b2be2473875aca88d46377b02747ec894e74622179c47c5211841be5be6e73"
  license "GPL-2.0"

  def install
    prefix.install(Dir["{*,.[!.]*}"] - [".brew_home"])
    bin.install_symlink Dir["#{prefix}/bin/*/*"]
  end
end
