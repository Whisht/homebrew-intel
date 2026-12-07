class GitDelta < Formula
  desc "Syntax-highlighting pager for git, diff, and grep output"
  homepage "https://github.com/dandavison/delta"
  url "https://github.com/Whisht/homebrew-intel/releases/download/prebuilt-intel/delta-0.23.0-x86_64-apple-darwin.tar.gz"
  version "0.23.0"
  sha256 "29e5b803d1970908428bb0800800a23a321a5f92a667ad68ec8d4c1ff1d43860"
  license "MIT"

  def install
    bin.install "delta"
  end

  test do
    assert_predicate(prefix/"bin/delta", :executable?)
  end
end
