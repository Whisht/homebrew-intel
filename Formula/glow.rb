class Glow < Formula
  desc "Render markdown on the CLI"
  homepage "https://github.com/charmbracelet/glow"
  url "https://github.com/charmbracelet/glow/releases/download/v3.1.0/glow_3.1.0_Darwin_x86_64.tar.gz"
  version "3.1.0"
  sha256 "a4e47dc3b017558d9da5b6c74908e6ccb535c13d979feaca1bfc93a1cccdde78"
  license "MIT"

  def install
    bin.install "glow"
    man1.install Dir["manpages/*.1*"]
    zsh_completion.install "completions/glow.zsh" if File.exist?("completions/glow.zsh")
    bash_completion.install "completions/glow.bash" if File.exist?("completions/glow.bash")
    fish_completion.install "completions/glow.fish" if File.exist?("completions/glow.fish")
  end

  test do
    assert_predicate(prefix/"bin/glow", :executable?)
  end
end
