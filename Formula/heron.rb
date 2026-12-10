class Heron < Formula
  desc "Sync your apps and their settings across Macs"
  homepage "https://github.com/themarinafoundry/heron"
  url "https://github.com/themarinafoundry/heron/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "31848e2656b0e3c2180cb0453f814136d3e4dbc4b701041d48ad6eef20aba95c"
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
