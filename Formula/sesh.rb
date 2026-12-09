class Sesh < Formula
  desc "Smart terminal session manager for tmux"
  homepage "https://github.com/joshmedeski/sesh"
  url "https://github.com/joshmedeski/sesh/releases/download/v2.36.0/sesh_Darwin_x86_64.tar.gz"
  version "2.36.0"
  sha256 "54496f99eacdd81a50e1939ca9303b295ddf06e879a3133c1d6db72b4b36b652"
  license "MIT"

  def install
    bin.install "sesh"
  end

  test do
    assert_predicate(prefix/"bin/sesh", :executable?)
  end
end
