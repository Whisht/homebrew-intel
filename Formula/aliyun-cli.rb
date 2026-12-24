class AliyunCli < Formula
  desc "Universal Command-Line Interface for Alibaba Cloud"
  homepage "https://github.com/aliyun/aliyun-cli"
  url "https://github.com/aliyun/aliyun-cli/releases/download/v3.7.4/aliyun-cli-macosx-3.7.4-amd64.tgz"
  sha256 "1cef64584fc39a22977346996d387126ad0f2ed6b9d4a29e17fca4e4ec074c2c"
  license "Apache-2.0"

  def install
    bin.install "aliyun"
  end

  test do
    assert_predicate(prefix/"bin/aliyun", :executable?)
  end
end
