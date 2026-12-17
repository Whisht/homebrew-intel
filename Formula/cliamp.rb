class Cliamp < Formula
  desc "Retro Winamp-inspired terminal music player"
  homepage "https://github.com/bjarneo/cliamp"
  url "https://github.com/bjarneo/cliamp/releases/download/v3.0.2/cliamp-darwin-amd64"
  version "3.0.2"
  sha256 "dd243d6fd525df8321aa79653774aea0c51178765c6966af839dab57169e652d"
  license "MIT"

  def install
    bin.install "cliamp-darwin-amd64" => "cliamp"
  end

  test do
    assert_predicate(prefix/"bin/cliamp", :executable?)
  end
end
