class GitDelta < Formula
  desc "Syntax-highlighting pager for git, diff, and grep output"
  homepage "https://github.com/dandavison/delta"
  url "https://github.com/Whisht/homebrew-intel/releases/download/prebuilt-intel/delta-0.25.0-x86_64-apple-darwin.tar.gz"
  sha256 "3df274c1509cb0cad27413d3aa793c462dd7b898fb241b710db9cc0ffe67646a"
  license "MIT"

  def install
    bin.install "delta"
  end

  test do
    assert_predicate(prefix/"bin/delta", :executable?)
  end
end
