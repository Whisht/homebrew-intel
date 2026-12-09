class Tokless < Formula
  desc "Unified pipeline for efficient and effective coding harnesses"
  homepage "https://github.com/HoangP8/tokless"
  url "https://github.com/HoangP8/tokless/releases/download/v1.0.19/tokless-darwin-x64"
  version "1.0.19"
  sha256 "c86a1aa6ef0602debe3193b274afb39ae99d0bec5b9a6a4bf11378333cca79cd"
  license "MIT"

  def install
    bin.install "tokless-darwin-x64" => "tokless"
  end

  test do
    assert_predicate(prefix/"bin/tokless", :executable?)
  end
end
