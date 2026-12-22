class AliyunCli < Formula
  desc "Universal Command-Line Interface for Alibaba Cloud"
  homepage "https://github.com/aliyun/aliyun-cli"
  url "https://github.com/aliyun/aliyun-cli/releases/download/v3.7.2/aliyun-cli-macosx-3.7.2-amd64.tgz"
  sha256 "4f33173ee2018867c6853e91c925ccf7a3d84f637f805c09e1bf89d0af62ed54"
  license "Apache-2.0"

  def install
    bin.install "aliyun"
  end

  test do
    assert_predicate(prefix/"bin/aliyun", :executable?)
  end
end
