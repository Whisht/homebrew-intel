class Gh < Formula
  desc "GitHub command-line tool"
  homepage "https://github.com/cli/cli"
  url "https://github.com/cli/cli/releases/download/v2.106.1/gh_2.106.1_macOS_amd64.zip"
  version "2.106.1"
  sha256 "58e9120d5a62718d5e9f467478e58177fe27a5764c421181742bcd10d961a5ba"
  license "MIT"

  def install
    bin.install "bin/gh"
    man1.install Dir["share/man/man1/*.1"]
  end

  test do
    assert_predicate(prefix/"bin/gh", :executable?)
  end
end
