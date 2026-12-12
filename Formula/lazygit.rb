class Lazygit < Formula
  desc "Simple terminal UI for git commands"
  homepage "https://github.com/jesseduffield/lazygit"
  url "https://github.com/jesseduffield/lazygit/releases/download/v0.68.0/lazygit_0.68.0_darwin_x86_64.tar.gz"
  sha256 "c1959acf74a07087eb5892a7064981a16b8438973723950a2936d6e76a3b1901"
  license "MIT"

  def install
    bin.install "lazygit"
  end

  test do
    assert_predicate(prefix/"bin/lazygit", :executable?)
  end
end
