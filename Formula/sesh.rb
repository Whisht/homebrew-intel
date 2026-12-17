class Sesh < Formula
  desc "Smart terminal session manager for tmux"
  homepage "https://github.com/joshmedeski/sesh"
  url "https://github.com/joshmedeski/sesh/releases/download/v2.38.0/sesh_Darwin_x86_64.tar.gz"
  version "2.38.0"
  sha256 "8af45a5741b7647be24d86297f8e39827645416937055a294f385e72e51c94a5"
  license "MIT"

  def install
    bin.install "sesh"
  end

  test do
    assert_predicate(prefix/"bin/sesh", :executable?)
  end
end
