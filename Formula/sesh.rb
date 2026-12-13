class Sesh < Formula
  desc "Smart terminal session manager for tmux"
  homepage "https://github.com/joshmedeski/sesh"
  url "https://github.com/joshmedeski/sesh/releases/download/v2.37.0/sesh_Darwin_x86_64.tar.gz"
  version "2.37.0"
  sha256 "840f177f33df495a61d25ccf32fcf05a88831a7379eae5f0b2ec64bf9b446198"
  license "MIT"

  def install
    bin.install "sesh"
  end

  test do
    assert_predicate(prefix/"bin/sesh", :executable?)
  end
end
