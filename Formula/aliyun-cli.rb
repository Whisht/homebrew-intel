class AliyunCli < Formula
  desc "Universal Command-Line Interface for Alibaba Cloud"
  homepage "https://github.com/aliyun/aliyun-cli"
  url "https://github.com/aliyun/aliyun-cli/releases/download/v3.7.1/aliyun-cli-macosx-3.7.1-amd64.tgz"
  sha256 "5f57a3355bf1d13aa2ab92b7ee5472f725de0c9235716edfdbdfb0804d5e0e76"
  license "Apache-2.0"

  def install
    bin.install "aliyun"
  end

  test do
    assert_predicate(prefix/"bin/aliyun", :executable?)
  end
end
