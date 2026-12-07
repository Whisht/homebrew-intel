class Tokless < Formula
  desc "Unified pipeline for efficient and effective coding harnesses"
  homepage "https://github.com/HoangP8/tokless"
  url "https://github.com/HoangP8/tokless/releases/download/v1.0.18/tokless-darwin-x64"
  version "1.0.18"
  sha256 "2f9c71e09d84cf6e44d58d0c77ca23e6042c7e478df65f9a72998587c6c056f3"
  license "MIT"

  def install
    bin.install "tokless-darwin-x64" => "tokless"
  end

  test do
    assert_predicate(prefix/"bin/tokless", :executable?)
  end
end
