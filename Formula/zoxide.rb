class Zoxide < Formula
  desc "Shell extension to navigate your filesystem faster"
  homepage "https://github.com/ajeetdsouza/zoxide"
  url "https://github.com/ajeetdsouza/zoxide/releases/download/v0.11.0/zoxide-0.11.0-x86_64-apple-darwin.tar.gz"
  version "0.11.0"
  sha256 "e14c3f17aa93ff5b4478c96ed46fe364b3723a342c8cb2d9255c94b02f75ed76"
  license "MIT"

  def install
    bin.install "zoxide"
    man1.install Dir["man/man1/*.1"]
    zsh_completion.install "completions/_zoxide" if File.exist?("completions/_zoxide")
    bash_completion.install "completions/zoxide.bash" if File.exist?("completions/zoxide.bash")
    fish_completion.install "completions/zoxide.fish" if File.exist?("completions/zoxide.fish")
  end

  test do
    assert_predicate(prefix/"bin/zoxide", :executable?)
  end
end
