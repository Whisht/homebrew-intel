class Neovim < Formula
  desc "Ambitious Vim-fork focused on extensibility and usability"
  homepage "https://github.com/neovim/neovim"
  url "https://github.com/neovim/neovim/releases/download/v0.13.0/nvim-macos-x86_64.tar.gz"
  version "0.13.0"
  sha256 "3762e9267659514fd361f3bed754be47ac28b416c4fa83098c88ff2a286eee79"
  license "Apache-2.0"

  def install
    prefix.install(Dir["{*,.[!.]*}"] - [".brew_home"])
  end

  test do
    assert_predicate(prefix/"bin/nvim", :executable?)
  end
end
