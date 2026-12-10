class Heron < Formula
  desc "Sync your apps and their settings across Macs"
  homepage "https://github.com/themarinafoundry/heron"
  url "https://github.com/themarinafoundry/heron/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "88333f5d7c060efbc8546e461e5d4fb9207bdf86797dc0f5a7a3263e2c0d9ff8"
  license "MIT"
  head "https://github.com/themarinafoundry/heron.git", branch: "main"

  depends_on "go" => :build
  depends_on :macos

  def install
    system "go", "build", *std_go_args(ldflags: "-X main.version=#{version}"), "./cmd/heron"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/heron --version")
  end
end
