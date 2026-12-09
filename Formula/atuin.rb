class Atuin < Formula
  desc "Improved shell history for zsh, bash, fish and nushell"
  homepage "https://github.com/atuinsh/atuin"
  url "https://github.com/atuinsh/atuin/releases/download/v18.27.0/atuin-x86_64-apple-darwin.tar.gz"
  version "18.27.0"
  sha256 "a292bd4343262b74c63b3d58d7f9eaffb2ff56eedcbaa20e261543f204a880e1"
  license "MIT"

  def install
    bin.install "atuin"
  end

  test do
    assert_predicate(prefix/"bin/atuin", :executable?)
  end
end
