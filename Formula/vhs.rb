class Vhs < Formula
  desc "Your CLI home video recorder - write terminal GIFs as code"
  homepage "https://github.com/charmbracelet/vhs"
  url "https://github.com/charmbracelet/vhs/releases/download/v2.0.1/vhs_2.0.1_Darwin_x86_64.tar.gz"
  sha256 "f83030b8caec560ba00635207e807b189b716eba6a2835374d557a93ec97dab1"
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
