class Tinytex < Formula
  desc "Lightweight, portable LaTeX distribution based on TeX Live"
  homepage "https://yihui.org/tinytex/"
  url "https://github.com/rstudio/tinytex-releases/releases/download/v2026.12/TinyTeX-darwin-v2026.12.tar.xz"
  version "2026.12"
  sha256 "ad77b07f8f589f029683051bdbc27da447dc7000bc7f27ec0ebc5eb3505a9526"

  def install
    prefix.install(Dir["{*,.[!.]*}"] - [".brew_home"])
    bin.install_symlink Dir["#{prefix}/bin/*/*"]
  end
end
