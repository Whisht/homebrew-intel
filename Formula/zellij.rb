class Zellij < Formula
  desc "Pluggable terminal workspace, with terminal multiplexer as the base feature"
  homepage "https://github.com/zellij-org/zellij"
  url "https://github.com/zellij-org/zellij/releases/download/v0.46.2/zellij-x86_64-apple-darwin.tar.gz"
  version "0.46.2"
  sha256 "357196e98bc621f51596350b60e2883672e758eb1295103aa9a090a41ed1b779"
  license "MIT"

  def install
    bin.install "zellij"
  end

  test do
    assert_predicate(prefix/"bin/zellij", :executable?)
  end
end
