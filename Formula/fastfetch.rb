class Fastfetch < Formula
  desc "Like neofetch, but much faster because written mostly in C"
  homepage "https://github.com/fastfetch-cli/fastfetch"
  url "https://github.com/fastfetch-cli/fastfetch/releases/download/2.73.1/fastfetch-macos-universal.tar.gz"
  version "2.73.1"
  sha256 "3719dd5eae0867bae61a088496ca35a3acc6bf7a798e5f692399fc6ee5443368"
  license "MIT"

  def install
    bin.install "usr/bin/fastfetch"
    bin.install "usr/bin/flashfetch"
    man1.install "usr/share/man/man1/fastfetch.1" if File.exist?("usr/share/man/man1/fastfetch.1")
    zsh_completion.install "usr/share/zsh/site-functions/_fastfetch" if File.exist?("usr/share/zsh/site-functions/_fastfetch")
    bash_completion.install "usr/share/bash-completion/completions/fastfetch" if File.exist?("usr/share/bash-completion/completions/fastfetch")
    fish_completion.install "usr/share/fish/vendor_completions.d/fastfetch.fish" if File.exist?("usr/share/fish/vendor_completions.d/fastfetch.fish")
  end

  test do
    assert_predicate(prefix/"bin/fastfetch", :executable?)
    assert_predicate(prefix/"bin/flashfetch", :executable?)
  end
end
