class Tided < Formula
  desc "Local context keeper CLI, daemon, and bounded read-only MCP server"
  homepage "https://tided.io"
  url "https://github.com/tided-io/tided/archive/refs/tags/v0.1.0-rc.2.tar.gz"
  sha256 "1d7236af9943ce9ab1e9ce73235cfc99570406f96c2f9144379a5a9e5b1dae59"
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
