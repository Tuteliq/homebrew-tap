class Tuteliq < Formula
  desc "AI-powered child safety analysis from your terminal"
  homepage "https://tuteliq.ai"
  url "https://registry.npmjs.org/@tuteliq/cli/-/cli-2.1.0.tgz"
  sha256 "9279f8d2e2d1d645159b3de4b9e8fc84a5775e32be1c4738cfdadbde0299866d"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "tuteliq", shell_output("#{bin}/tuteliq --version")
  end
end
