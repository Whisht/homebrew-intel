class Sesh < Formula
  desc "Smart terminal session manager for tmux"
  homepage "https://github.com/joshmedeski/sesh"
  url "https://github.com/joshmedeski/sesh/releases/download/v2.35.0/sesh_Darwin_x86_64.tar.gz"
  version "2.35.0"
  sha256 "137922e854e1c1a05ac597872271998ccc6034747249a6d2cd2a3ce856d5a852"
  license "MIT"

  def install
    bin.install "sesh"
  end

  test do
    assert_predicate(prefix/"bin/sesh", :executable?)
  end
end
