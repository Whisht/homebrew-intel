class Bottom < Formula
  desc "Yet another cross-platform graphical process/system monitor"
  homepage "https://github.com/ClementTsang/bottom"
  url "https://github.com/ClementTsang/bottom/releases/download/0.16.0/bottom_x86_64-apple-darwin.tar.gz"
  version "0.16.0"
  sha256 "e41b1516987cf3fc1536df7fdac8ef2280e3eed372bd0d0cd407c211e8fa1c7f"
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
