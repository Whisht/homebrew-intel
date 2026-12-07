class OpensslAT3 < Formula
  desc "Cryptography and SSL/TLS Toolkit (standalone Intel build)"
  homepage "https://openssl-library.org"
  url "https://github.com/Whisht/homebrew-intel/releases/download/prebuilt-intel/openssl%403-v3.5.10-x86_64-apple-darwin.tar.gz"
  version "3.5.10"
  sha256 "6c67c876797893eff96a2cfbcefdec9ee77d46847b73ccf799d3194dbe7a32d5"
  license "Apache-2.0"
  compatibility_version 1
  keg_only "versioned formula; link it with brew link whisht/intel/openssl@3"

  def install
    prefix.install Dir["opt/openssl@3/*"]
    (etc/"openssl@3").install Dir["etc/openssl@3/*"]
  end

  test do
    assert_predicate(prefix/"bin/openssl", :executable?)
  end
end
