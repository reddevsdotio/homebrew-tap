# Written by the release workflow of reddevsdotio/zamu from docker/homebrew/zamu.rb.template.
# Changes made here are overwritten by the next release.
class Zamu < Formula
  desc "Command-line client for Zamu, self-hosted project management for AI agents"
  homepage "https://github.com/reddevsdotio/zamu"
  url "https://registry.npmjs.org/@reddevs/zamu/-/zamu-0.14.0.tgz"
  sha256 "5bd4094cf750ac927e31f1efec3cf5d24c012eee0aa867ffe608f1faf9606b29"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/zamu --version").strip
  end
end
