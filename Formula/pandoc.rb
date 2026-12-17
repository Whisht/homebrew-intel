class Pandoc < Formula
  desc "Swiss-army knife of markup format conversion"
  homepage "https://github.com/jgm/pandoc"
  url "https://github.com/jgm/pandoc/releases/download/3.15/pandoc-3.15-x86_64-macOS.zip"
  sha256 "90e0c66d00fb4dd2333c11d26498f57093548a68e58a1d0f5ffe874dd8624ca8"
  license "GPL-2.0-or-later"

  def install
    bin.install "bin/pandoc"
    bin.install "bin/pandoc-lua"
    bin.install "bin/pandoc-server"
    man1.install Dir["share/man/man1/*.1"]
  end

  test do
    assert_predicate(prefix/"bin/pandoc", :executable?)
    assert_predicate(prefix/"bin/pandoc-lua", :executable?)
    assert_predicate(prefix/"bin/pandoc-server", :executable?)
  end
end
