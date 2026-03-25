class Tessera < Formula
  desc "AI-powered acceptance testing for iOS — verify what users see matches what your API sends"
  homepage "https://withtessera.ai"
  version "0.1.1"
  license "MIT"

  on_arm do
    url "https://github.com/withtessera/releases/releases/download/v0.1.1/tessera-darwin-arm64.tar.gz"
    sha256 "501404db151b738c961159dcf8d444e03578130ac67c6ca6243c201043f1153f"

    def install
      bin.install "tessera-darwin-arm64" => "tessera"
    end
  end

  on_intel do
    url "https://github.com/withtessera/releases/releases/download/v0.1.1/tessera-darwin-x64.tar.gz"
    sha256 "9d9d7a78de669502e73df0f4035c4bc5e60fa5b366cd913d1e6e9718a6691bca"

    def install
      bin.install "tessera-darwin-x64" => "tessera"
    end
  end

  test do
    assert_match "0.1", shell_output("#{bin}/tessera --version")
  end
end
