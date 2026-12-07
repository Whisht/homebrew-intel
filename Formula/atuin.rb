class Atuin < Formula
  desc "Improved shell history for zsh, bash, fish and nushell"
  homepage "https://github.com/atuinsh/atuin"
  url "https://github.com/atuinsh/atuin/releases/download/v18.26.0/atuin-x86_64-apple-darwin.tar.gz"
  version "18.26.0"
  sha256 "35d31a07a02a94851ed23d91cced196f997c34f0967170a2f9697b6f0f804724"
  license "MIT"

  def install
    bin.install "atuin"
  end

  test do
    assert_predicate(prefix/"bin/atuin", :executable?)
  end
end
