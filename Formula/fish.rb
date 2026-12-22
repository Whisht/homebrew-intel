class Fish < Formula
  desc "User-friendly command-line shell for UNIX-like operating systems"
  homepage "https://fishshell.com"
  url "https://github.com/fish-shell/fish-shell/releases/download/4.10.0/fish-4.10.0.app.zip"
  sha256 "4d57140838d1f05701c67bce1282c8dde1fc7d1f6ba5693e9dfe8ac14229ceb1"
  license "GPL-2.0-only"

  def install
    prefix.install Dir["Contents/Resources/base/usr/local/*"]
  end

  test do
    assert_predicate(prefix/"bin/fish", :executable?)
  end
end
