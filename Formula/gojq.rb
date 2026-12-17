class Gojq < Formula
  desc "Pure Go implementation of jq"
  homepage "https://github.com/itchyny/gojq"
  url "https://github.com/itchyny/gojq/releases/download/v0.12.21/gojq_v0.12.21_darwin_amd64.zip"
  sha256 "f2dce3efa7e0a12313137483815694f470b14b1b7a51301f87e446daec4fdbae"
  license "MIT"

  def install
    bin.install "gojq"
    zsh_completion.install "_gojq" if File.exist?("_gojq")
  end

  test do
    assert_predicate(prefix/"bin/gojq", :executable?)
  end
end
