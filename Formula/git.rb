class Git < Formula
  desc "Distributed revision control system (standalone Intel build)"
  homepage "https://git-scm.com"
  url "https://github.com/Whisht/homebrew-intel/releases/download/prebuilt-intel/git-v2.56.1-x86_64-apple-darwin.tar.gz"
  version "2.56.1"
  sha256 "28601935cd28a4d1aaaa36aba9d9ea65a7b1a15f026c9735934e12ef7c31ed6d"
  license "GPL-2.0-only AND GPL-2.0-or-later AND LGPL-2.1-or-later AND BSD-3-Clause AND MIT"

  def install
    prefix.install(Dir["{*,.[!.]*}"] - [".brew_home"])
  end

  test do
    assert_predicate(prefix/"bin/git", :executable?)
  end
end
