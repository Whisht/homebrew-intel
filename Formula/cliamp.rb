class Cliamp < Formula
  desc "Retro Winamp-inspired terminal music player"
  homepage "https://github.com/bjarneo/cliamp"
  url "https://github.com/bjarneo/cliamp/releases/download/v2.5.0/cliamp-darwin-amd64"
  version "2.5.0"
  sha256 "9cbf86f5bf90fabe87135fdd0f5c2e055bda8ad77b78295814336297e0b15207"
  license "MIT"

  def install
    bin.install "cliamp-darwin-amd64" => "cliamp"
  end

  test do
    assert_predicate(prefix/"bin/cliamp", :executable?)
  end
end
