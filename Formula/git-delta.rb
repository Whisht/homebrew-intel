class GitDelta < Formula
  desc "Syntax-highlighting pager for git, diff, and grep output"
  homepage "https://github.com/dandavison/delta"
  url "https://github.com/Whisht/homebrew-intel/releases/download/prebuilt-intel/delta-0.24.0-x86_64-apple-darwin.tar.gz"
  sha256 "1e73614d6115349e28866dbccfc41228dda9dc29ee5e2e96603e2b5f6715afbb"
  license "MIT"

  def install
    bin.install "delta"
  end

  test do
    assert_predicate(prefix/"bin/delta", :executable?)
  end
end
