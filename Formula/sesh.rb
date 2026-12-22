class Sesh < Formula
  desc "Smart terminal session manager for tmux"
  homepage "https://github.com/joshmedeski/sesh"
  url "https://github.com/joshmedeski/sesh/releases/download/v2.39.0/sesh_Darwin_x86_64.tar.gz"
  version "2.39.0"
  sha256 "ddc52086877078ae205318d72553da0eb645d9e91ceca230f04b053a196f5314"
  license "MIT"

  def install
    bin.install "sesh"
  end

  test do
    assert_predicate(prefix/"bin/sesh", :executable?)
  end
end
