class Git < Formula
  desc "Distributed revision control system (standalone Intel build)"
  homepage "https://git-scm.com"
  url "https://github.com/Whisht/homebrew-intel/releases/download/prebuilt-intel/git-v2.98.0-x86_64-apple-darwin.tar.gz"
  sha256 "5657aecad52210dcab14709f773fd8ee5ae6c6ac0f0ee5e6df895bc2c5f4d4c5"
  license all_of: ["GPL-2.0-only", "GPL-2.0-or-later", "LGPL-2.1-or-later", "BSD-3-Clause", "MIT"]

  def install
    prefix.install(Dir["{*,.[!.]*}"] - [".brew_home"])
  end

  test do
    assert_predicate(prefix/"bin/git", :executable?)
  end
end
