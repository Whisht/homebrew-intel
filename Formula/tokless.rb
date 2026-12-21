class Tokless < Formula
  desc "Unified pipeline for efficient and effective coding harnesses"
  homepage "https://github.com/HoangP8/tokless"
  url "https://github.com/HoangP8/tokless/releases/download/v1.0.22/tokless-darwin-x64"
  version "1.0.22"
  sha256 "f7c759b1bf3f17bbed2effd0bbf2420167e09a87610ba3fbfa65354b439ed0ce"
  license "MIT"

  def install
    bin.install "tokless-darwin-x64" => "tokless"
  end

  test do
    assert_predicate(prefix/"bin/tokless", :executable?)
  end
end
