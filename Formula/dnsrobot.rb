class Dnsrobot < Formula
  desc "DNS lookups, WHOIS, SSL checks, and 50+ network tools — powered by dnsrobot.net"
  homepage "https://dnsrobot.net"
  url "https://registry.npmjs.org/dnsrobot/-/dnsrobot-0.1.0.tgz"
  sha256 ""
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "dnsrobot", shell_output("#{bin}/dnsrobot --help 2>&1", 1)
  end
end
