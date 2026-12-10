class Tokless < Formula
  desc "Unified pipeline for efficient and effective coding harnesses"
  homepage "https://github.com/HoangP8/tokless"
  url "https://github.com/HoangP8/tokless/releases/download/v1.0.20/tokless-darwin-x64"
  version "1.0.20"
  sha256 "ad8b5affdaf51aa81a0ca9febaa4f40f776a78692fc2dfe1f8266a586f6a62f2"
  license "MIT"

  def install
    bin.install "tokless-darwin-x64" => "tokless"
  end

  test do
    assert_predicate(prefix/"bin/tokless", :executable?)
  end
end
