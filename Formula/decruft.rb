# Homebrew formula for Matthew-Eucaristo/homebrew-tap (Formula/decruft.rb).
# Builds from the tagged source tarball. Bump `url` and `sha256` per release;
# see RELEASING.md.
class Decruft < Formula
  desc "See and reclaim what a developer's machine accumulates, the official way"
  homepage "https://github.com/Matthew-Eucaristo/decruft"
  url "https://github.com/Matthew-Eucaristo/decruft/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "efeebaea7f16e6ba06e2ba5b095de00352ca7a564968770e7db3c3a889531f54"
  license "MIT"
  head "https://github.com/Matthew-Eucaristo/decruft.git", branch: "main"

  depends_on "go" => :build
  # The family cleaners decruft shows and hands removals back to.
  depends_on "matthew-eucaristo/tap/fell"
  depends_on "matthew-eucaristo/tap/flutterkill"
  depends_on "matthew-eucaristo/tap/nodekill"
  depends_on "matthew-eucaristo/tap/rustkill"

  def install
    system "go", "build", *std_go_args(ldflags: "-X main.version=#{version}")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/decruft --version")
    output = shell_output("#{bin}/decruft --json --no-family")
    assert_match "\"schema_version\": 1", output
  end
end
