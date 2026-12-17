class Gh < Formula
  desc "GitHub command-line tool"
  homepage "https://github.com/cli/cli"
  url "https://github.com/cli/cli/releases/download/v2.108.0/gh_2.108.0_macOS_amd64.zip"
  sha256 "6cbee34b495083414c5d24539741b1cd0628ac96f8ee1007ca205f1a4a3f50c4"
  license "MIT"

  def install
    bin.install "bin/gh"
    man1.install Dir["share/man/man1/*.1"]
  end

  test do
    assert_predicate(prefix/"bin/gh", :executable?)
  end
end
