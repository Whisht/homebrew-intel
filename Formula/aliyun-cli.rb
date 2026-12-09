class AliyunCli < Formula
  desc "Universal Command-Line Interface for Alibaba Cloud"
  homepage "https://github.com/aliyun/aliyun-cli"
  url "https://github.com/aliyun/aliyun-cli/releases/download/v3.6.1/aliyun-cli-macosx-3.6.1-amd64.tgz"
  sha256 "e69b06db62392d114a2057f1945e609dc642ae5964ff797974eb01d0b07b7abd"
  license "Apache-2.0"

  def install
    bin.install "aliyun"
  end

  test do
    assert_predicate(prefix/"bin/aliyun", :executable?)
  end
end
