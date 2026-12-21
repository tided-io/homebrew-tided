class Tided < Formula
  desc "Local context keeper CLI, daemon, and bounded read-only MCP server"
  homepage "https://tided.io"
  url "https://github.com/tided-io/tided/archive/refs/tags/v0.1.0-rc.1.tar.gz"
  sha256 "ab9ef988d862570992e6efd0c3ac1bee46715a694c6e7dd788ff05538dd4d182"
  license "Apache-2.0"

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    system "go", "build", *std_go_args(ldflags: "-s -w"), "./cmd/tided"
  end

  def caveats
    <<~EOS
      To register the per-user TIDED background daemon (launchd on macOS, systemd on Linux; no root):
        tided install

      To remove the background daemon while keeping your local store:
        tided uninstall
    EOS
  end

  test do
    assert_match "tided — TIDED keeper CLI and MCP server", shell_output("#{bin}/tided -h 2>&1", 2)
  end
end
