class Bottom < Formula
  desc "Yet another cross-platform graphical process/system monitor"
  homepage "https://github.com/ClementTsang/bottom"
  url "https://github.com/ClementTsang/bottom/releases/download/0.16.1/bottom_x86_64-apple-darwin.tar.gz"
  version "0.16.1"
  sha256 "ba0f9b0b8322ea5fe0163c5007a1b267a42ad5d0b7f272513c4069a174ed5a2b"
  license "MIT"

  def install
    bin.install "btm"
    zsh_completion.install "completion/_btm" if File.exist?("completion/_btm")
    bash_completion.install "completion/btm.bash" if File.exist?("completion/btm.bash")
    fish_completion.install "completion/btm.fish" if File.exist?("completion/btm.fish")
  end

  test do
    assert_predicate(prefix/"bin/btm", :executable?)
  end
end
