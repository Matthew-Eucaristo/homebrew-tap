# Homebrew formula for Matthew-Eucaristo/homebrew-tap (Formula/lately.rb).
# Builds from the tagged source tarball. Bump `url` and `sha256` per release;
# see RELEASING.md.
class Lately < Formula
  desc "What just happened on my machine? A classified timeline from OS logs"
  homepage "https://github.com/Matthew-Eucaristo/lately"
  url "https://github.com/Matthew-Eucaristo/lately/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "d6e06a1c737759e062d8e55843d5102e537a4f39d4b23649e7fa653643fc7eee"
  license "MIT"
  head "https://github.com/Matthew-Eucaristo/lately.git", branch: "main"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-X main.version=#{version}")
  end

  def caveats
    <<~EOS
      lately keeps one small file of salted hashes so it can mark new things
      as NEW: ~/Library/Application Support/lately/baseline.v1.json (macOS)
      or ~/.config/lately/baseline.v1.json (Linux).
      Remove it with `lately forget` before `brew uninstall lately`, or run
      with --no-baseline to never create it.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lately --version")
    assert_match "persist.launch_agent", shell_output("#{bin}/lately rules")
    assert_match "No baseline", shell_output("HOME=#{testpath} #{bin}/lately forget")
  end
end
