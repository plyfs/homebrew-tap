# typed: false
# frozen_string_literal: true

class Plyfs < Formula
  desc "Cross-platform VFS mounter and CowGit CoW Git sandboxes"
  homepage "https://plyfs.github.io/"
  url "https://github.com/plyfs/plyfs/releases/download/v0.5.4/plyfs-macos-mit-0.5.4-universal.tar.gz"
  version "0.5.4"
  sha256 "28b36cabe069e9db46d6b7b9cb153dc7a8756642fc886f8be085f526e0c943c9"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_linux do
    on_intel do
      url "https://github.com/plyfs/plyfs/releases/download/v0.5.4/plyfs-linux-mit-0.5.4-x86_64-static.tar.gz"
      sha256 "bbed5a4944f80fadb6104626d9985df7ba720cecb5fd30854d875d5331379179"
    end

    on_arm do
      url "https://github.com/plyfs/plyfs/releases/download/v0.5.4/plyfs-linux-mit-0.5.4-aarch64-static.tar.gz"
      sha256 "ca0803fb16f603e07decf74388520c9e1ca2c2705abe95c6b0f0e94cc4d63612"
    end
  end

  def install
    prefix.install Dir["*"]
  end

  def caveats
    <<~EOS
      Installed tools:
        - plyfs / plyfs-inspect : zero-extract image inspection (28+ formats; Linux also includes FUSE3 mounter)
        - cowgit / git-cow      : instant Copy-on-Write Git sandboxes, worktrees & 19-tool MCP server

      Verify environment readiness:
        plyfs doctor
        cowgit doctor
    EOS
  end

  test do
    assert_match "plyfs 0.5.4", shell_output("#{bin}/plyfs --version")
    assert_match "cowgit", shell_output("#{bin}/cowgit --version")
    assert_match "cowgit", shell_output("#{bin}/git-cow --version")

    mcp_out = pipe_output("#{bin}/cowgit mcp", "{\"jsonrpc\":\"2.0\",\"id\":1,\"method\":\"tools/list\"}\n")
    assert_match "sandbox_create", mcp_out
    assert_match "worktree_remove", mcp_out
  end
end
