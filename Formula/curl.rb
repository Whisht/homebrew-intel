class Curl < Formula
  desc "Get a file from an HTTP, HTTPS or FTP server (static standalone build)"
  homepage "https://curl.se"
  url "https://github.com/stunnel/static-curl/releases/download/8.24.0/curl-macos-x86_64-8.24.0.tar.xz"
  sha256 "a203956475a94e4ab1147bde874902268a35f5d34a511f3ae02e98d594461b12"
  license "curl"

  def install
    bin.install "curl"
  end

  test do
    assert_predicate(prefix/"bin/curl", :executable?)
  end
end
