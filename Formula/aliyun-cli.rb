class AliyunCli < Formula
  desc "Universal Command-Line Interface for Alibaba Cloud"
  homepage "https://github.com/aliyun/aliyun-cli"
  url "https://github.com/aliyun/aliyun-cli/releases/download/v3.7.0/aliyun-cli-macosx-3.7.0-amd64.tgz"
  sha256 "a18d901d68895ed8da1237b32366844843b8e3882b4bef61de5167160ad39014"
  license "Apache-2.0"

  def install
    bin.install "aliyun"
  end

  test do
    assert_predicate(prefix/"bin/aliyun", :executable?)
  end
end
