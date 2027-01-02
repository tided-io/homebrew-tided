class Tided < Formula
  desc "Local context keeper CLI, daemon, and bounded read-only MCP server"
  homepage "https://tided.io"
  url "https://github.com/tided-io/tided/archive/refs/tags/v0.1.0-rc.3.tar.gz"
  sha256 "631e171d630758d96fc13376a1408503d1310bd580e984c581fae18726325bb4"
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
