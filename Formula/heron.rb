class Heron < Formula
  desc "Sync your apps and their settings across Macs"
  homepage "https://github.com/themarinafoundry/heron"
  url "https://github.com/themarinafoundry/heron/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "432b745a6046f60394baec2d74c23196ab8be1e64e6397f498db5d937d8b08b3"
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
