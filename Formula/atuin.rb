class Atuin < Formula
  desc "Improved shell history for zsh, bash, fish and nushell"
  homepage "https://github.com/atuinsh/atuin"
  url "https://github.com/atuinsh/atuin/releases/download/v18.29.0/atuin-x86_64-apple-darwin.tar.gz"
  version "18.29.0"
  sha256 "2cfc8cc3da88a0995785c5dbc123ace9b6f71163f061cd3c59f0e49409c8da24"
  license "MIT"

  def install
    bin.install "atuin"
  end

  test do
    assert_predicate(prefix/"bin/atuin", :executable?)
  end
end
