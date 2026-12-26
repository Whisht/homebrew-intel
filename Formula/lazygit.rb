class Lazygit < Formula
  desc "Simple terminal UI for git commands"
  homepage "https://github.com/jesseduffield/lazygit"
  url "https://github.com/jesseduffield/lazygit/releases/download/v0.69.0/lazygit_0.69.0_darwin_x86_64.tar.gz"
  sha256 "13aa1d55df4105924720168ffcde5ea59d819361854c5189d74806f9221953da"
  license "MIT"

  def install
    bin.install "lazygit"
  end

  test do
    assert_predicate(prefix/"bin/lazygit", :executable?)
  end
end
