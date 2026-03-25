class Tessera < Formula
  desc "AI-powered acceptance testing for iOS — verify what users see matches what your API sends"
  homepage "https://withtessera.ai"
  url "https://registry.npmjs.org/@withtessera/cli/-/cli-0.1.1.tgz"
  sha256 "772db3ca9861dd0aa9851a5c9c11ec0c070256b2aa620cb8efc3b0d27a611267"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "0.1.1", shell_output("#{bin}/tessera --version")
  end
end
