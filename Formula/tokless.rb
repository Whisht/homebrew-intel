class Tokless < Formula
  desc "Unified pipeline for efficient and effective coding harnesses"
  homepage "https://github.com/HoangP8/tokless"
  url "https://github.com/HoangP8/tokless/releases/download/v1.0.24/tokless-darwin-x64"
  version "1.0.24"
  sha256 "dce497bcadfc63b91c43bb75ac8b57ea0f9ae886fa78fe13d6d61fd4cd134760"
  license "MIT"

  def install
    bin.install "tokless-darwin-x64" => "tokless"
  end

  test do
    assert_predicate(prefix/"bin/tokless", :executable?)
  end
end
