class Neovim < Formula
  desc "Ambitious Vim-fork focused on extensibility and usability"
  homepage "https://github.com/neovim/neovim"
  url "https://github.com/neovim/neovim/releases/download/v0.12.7/nvim-macos-x86_64.tar.gz"
  version "0.12.7"
  sha256 "1a50e1483158dd5a12e7ebdbdef194848950e25589e948ddfa00ec02fd49c7b5"
  license "Apache-2.0"

  def install
    prefix.install(Dir["{*,.[!.]*}"] - [".brew_home"])
  end

  test do
    assert_predicate(prefix/"bin/nvim", :executable?)
  end
end
