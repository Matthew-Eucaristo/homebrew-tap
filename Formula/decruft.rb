# Homebrew formula for Matthew-Eucaristo/homebrew-tap (Formula/decruft.rb).
# Builds from the tagged source tarball. Bump `url` and `sha256` per release;
# see RELEASING.md.
class Decruft < Formula
  desc "See and reclaim what a developer's machine accumulates, the official way"
  homepage "https://github.com/Matthew-Eucaristo/decruft"
  url "https://github.com/Matthew-Eucaristo/decruft/archive/refs/tags/v0.6.0.tar.gz"
  sha256 "95b0747c052c959c6f8cfe21b0dd6df87d170f65b81413029c23e35eb9dc2a87"
  license "MIT"
  head "https://github.com/Matthew-Eucaristo/decruft.git", branch: "main"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-X main.version=#{version}")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/decruft --version")
    output = shell_output("#{bin}/decruft --json")
    assert_match "\"schema_version\": 1", output
  end
end
