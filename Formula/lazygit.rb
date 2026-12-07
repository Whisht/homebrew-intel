class Lazygit < Formula
  desc "Simple terminal UI for git commands"
  homepage "https://github.com/jesseduffield/lazygit"
  url "https://github.com/jesseduffield/lazygit/releases/download/v0.67.0/lazygit_0.67.0_darwin_x86_64.tar.gz"
  version "0.67.0"
  sha256 "3038d8745ae35bba758351995967db76e7c5e8b88da80d0f86fb4f55211754eb"
  license "MIT"

  def install
    bin.install "lazygit"
  end

  test do
    assert_predicate(prefix/"bin/lazygit", :executable?)
  end
end
