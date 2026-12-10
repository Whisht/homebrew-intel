class AliyunCli < Formula
  desc "Universal Command-Line Interface for Alibaba Cloud"
  homepage "https://github.com/aliyun/aliyun-cli"
  url "https://github.com/aliyun/aliyun-cli/releases/download/v3.6.2/aliyun-cli-macosx-3.6.2-amd64.tgz"
  sha256 "ea7fad1b12fc5fb25233a6d0ffd165ea3334719a0c3a320aaf1e0dbe942c8901"
  license "Apache-2.0"

  def install
    bin.install "aliyun"
  end

  test do
    assert_predicate(prefix/"bin/aliyun", :executable?)
  end
end
