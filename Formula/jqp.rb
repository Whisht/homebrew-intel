class Jqp < Formula
  desc "TUI playground to experiment with jq"
  homepage "https://github.com/noahgorstein/jqp"
  url "https://github.com/noahgorstein/jqp/releases/download/v0.9.0/jqp_Darwin_x86_64.tar.gz"
  version "0.9.0"
  sha256 "a48d7b125a3f7fa6548bf8b1699b41be1f74a13c48d8ada31ebef994eea3fc5f"
  license "MIT"

  def install
    bin.install "jqp"
  end

  test do
    assert_predicate(prefix/"bin/jqp", :executable?)
  end
end
