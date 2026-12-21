class Pcre2 < Formula
  desc "Perl compatible regular expressions library with a new API (standalone Intel build)"
  homepage "https://www.pcre.org/"
  url "https://github.com/Whisht/homebrew-intel/releases/download/prebuilt-intel/pcre2-v10.50-x86_64-apple-darwin.tar.gz"
  sha256 "4e6f28f2fc94bd7b72cd428621cdc93f1b145ecfe60b6edc54767ef14e75a574"
  license "BSD-3-Clause"
  compatibility_version 1
  uses_from_macos "bzip2"

  def install
    prefix.install(Dir["{*,.[!.]*}"] - [".brew_home"])
  end

  test do
    assert_predicate(prefix/"bin/pcre2grep", :executable?)
    assert_predicate(prefix/"bin/pcre2test", :executable?)
    assert_predicate(prefix/"bin/pcre2-config", :executable?)
  end
end
