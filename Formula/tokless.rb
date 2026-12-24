class Tokless < Formula
  desc "Unified pipeline for efficient and effective coding harnesses"
  homepage "https://github.com/HoangP8/tokless"
  url "https://github.com/HoangP8/tokless/releases/download/v1.0.27/tokless-darwin-x64"
  version "1.0.27"
  sha256 "667ba7b52d0f9afe2820023b2e31006c71954db448da0747fd5b461bc40d219e"
  license "MIT"

  def install
    bin.install "tokless-darwin-x64" => "tokless"
  end

  test do
    assert_predicate(prefix/"bin/tokless", :executable?)
  end
end
