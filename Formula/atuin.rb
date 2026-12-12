class Atuin < Formula
  desc "Improved shell history for zsh, bash, fish and nushell"
  homepage "https://github.com/atuinsh/atuin"
  url "https://github.com/atuinsh/atuin/releases/download/v18.28.0/atuin-x86_64-apple-darwin.tar.gz"
  version "18.28.0"
  sha256 "0ac4b1ffcb82154043eee3a45e037b257daccf8ceaa951b21f188cb092546755"
  license "MIT"

  def install
    bin.install "atuin"
  end

  test do
    assert_predicate(prefix/"bin/atuin", :executable?)
  end
end
