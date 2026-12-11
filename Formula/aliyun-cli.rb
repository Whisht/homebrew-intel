class AliyunCli < Formula
  desc "Universal Command-Line Interface for Alibaba Cloud"
  homepage "https://github.com/aliyun/aliyun-cli"
  url "https://github.com/aliyun/aliyun-cli/releases/download/v3.6.3/aliyun-cli-macosx-3.6.3-amd64.tgz"
  sha256 "ba8d6036b78c9a177b8932f3c3f9dd0373fc4d7c7ee66f4187d250e59e1cf11d"
  license "Apache-2.0"

  def install
    bin.install "aliyun"
  end

  test do
    assert_predicate(prefix/"bin/aliyun", :executable?)
  end
end
