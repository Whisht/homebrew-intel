class Diffnav < Formula
  desc "Git diff pager based on delta with a file tree, ala GitHub"
  homepage "https://github.com/dlvhdr/diffnav"
  url "https://github.com/dlvhdr/diffnav/releases/download/v0.14.0/diffnav_Darwin_x86_64.tar.gz"
  version "0.14.0"
  sha256 "b22dce2d4f37fbdf7be6a7f8f5d356fa4ac5071d06502975f3d47d5076595f2c"
  license "MIT"

  def install
    bin.install "diffnav"
  end

  test do
    assert_predicate(prefix/"bin/diffnav", :executable?)
  end
end
