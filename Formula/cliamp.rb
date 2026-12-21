class Cliamp < Formula
  desc "Retro Winamp-inspired terminal music player"
  homepage "https://github.com/bjarneo/cliamp"
  url "https://github.com/bjarneo/cliamp/releases/download/v3.1.0/cliamp-darwin-amd64"
  version "3.1.0"
  sha256 "8dc16c8a38f83bc50b779d4815bd07d776e3f5536ad14693f6119cb918115017"
  license "MIT"

  def install
    bin.install "cliamp-darwin-amd64" => "cliamp"
  end

  test do
    assert_predicate(prefix/"bin/cliamp", :executable?)
  end
end
