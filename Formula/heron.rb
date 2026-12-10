class Heron < Formula
  desc "Sync your apps and their settings across Macs"
  homepage "https://github.com/themarinafoundry/heron"
  url "https://github.com/themarinafoundry/heron/archive/refs/tags/v0.2.5.tar.gz"
  sha256 "9a8e3bf4f100f4940497d14f5d7a98c1fb81925a3f887bbfb10263b607e287af"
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
