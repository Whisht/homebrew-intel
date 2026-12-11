class Gh < Formula
  desc "GitHub command-line tool"
  homepage "https://github.com/cli/cli"
  url "https://github.com/cli/cli/releases/download/v2.107.0/gh_2.107.0_macOS_amd64.zip"
  sha256 "fdaeb8bc75e2af94ef5beb57723c9d7521e546070479dffa370f98de95f006be"
  license "MIT"

  def install
    bin.install "bin/gh"
    man1.install Dir["share/man/man1/*.1"]
  end

  test do
    assert_predicate(prefix/"bin/gh", :executable?)
  end
end
