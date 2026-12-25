class Tokless < Formula
  desc "Unified pipeline for efficient and effective coding harnesses"
  homepage "https://github.com/HoangP8/tokless"
  url "https://github.com/HoangP8/tokless/releases/download/v1.0.28/tokless-darwin-x64"
  version "1.0.28"
  sha256 "b1ef255c6282f37605094344e84a05842693c4683dbd5cd4d609bb66e32456e0"
  license "MIT"

  def install
    bin.install "tokless-darwin-x64" => "tokless"
  end

  test do
    assert_predicate(prefix/"bin/tokless", :executable?)
  end
end
