class Restic < Formula
  desc "Fast, secure, efficient backup program"
  homepage "https://restic.net/"
  url "https://github.com/Whisht/homebrew-intel/releases/download/prebuilt-intel/restic-v0.20.0-x86_64-apple-darwin.tar.gz"
  sha256 "fbb2d2e0011958c9f2cd10eb78ea3ee92ec171af5a9e3e00017c6e3425f874d5"
  license "BSD-2-Clause"

  def install
    bin.install "restic"
  end

  test do
    assert_predicate(prefix/"bin/restic", :executable?)
  end
end
