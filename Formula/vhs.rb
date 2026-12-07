class Vhs < Formula
  desc "Your CLI home video recorder - write terminal GIFs as code"
  homepage "https://github.com/charmbracelet/vhs"
  url "https://github.com/charmbracelet/vhs/releases/download/v2.0.0/vhs_2.0.0_Darwin_x86_64.tar.gz"
  version "2.0.0"
  sha256 "2fa8617fb6de80c6830f8216566750b59dc31964a0052b1590baf3b48f897e1a"
  license "MIT"

  def install
    bin.install "vhs"
    man1.install Dir["manpages/*.1*"]
    zsh_completion.install "completions/vhs.zsh" if File.exist?("completions/vhs.zsh")
    bash_completion.install "completions/vhs.bash" if File.exist?("completions/vhs.bash")
    fish_completion.install "completions/vhs.fish" if File.exist?("completions/vhs.fish")
  end

  test do
    assert_predicate(prefix/"bin/vhs", :executable?)
  end
end
