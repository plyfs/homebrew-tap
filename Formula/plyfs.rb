# typed: false
# frozen_string_literal: true

class Plyfs < Formula
  desc "Cross-platform VFS mounter and CowGit CoW Git sandboxes"
  homepage "https://plyfs.github.io/"
  url "https://github.com/plyfs/plyfs/releases/download/v0.5.0/plyfs-macos-mit-0.5.0-universal.tar.gz"
  version "0.5.0"
  sha256 "3cbcc716a45dc25c97cafde9353e14ac31f8455ceb62c7bee3ed914ce6a3a882"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_linux do
    on_intel do
      url "https://github.com/plyfs/plyfs/releases/download/v0.5.0/plyfs-linux-mit-0.5.0-x86_64-static.tar.gz"
      sha256 "aa1ab843472548cd299f8231baedecb64b9bf6db435ff80c09a82a123c6e5692"
    end

    on_arm do
      url "https://github.com/plyfs/plyfs/releases/download/v0.5.0/plyfs-linux-mit-0.5.0-aarch64-static.tar.gz"
      sha256 "351685bffca3ea5bda07430ed72e21d7698ebb461a6112ba3c533686c16ad8b1"
    end
  end

  def install
    prefix.install Dir["*"]
  end

  def caveats
    <<~EOS
      Installed tools:
        - plyfs / plyfs-inspect : zero-extract image inspection (28+ formats; Linux also includes FUSE3 mounter)
        - cowgit / git-cow      : instant Copy-on-Write Git sandboxes, worktrees & 14-tool MCP server

      Verify environment readiness:
        plyfs doctor
        cowgit doctor
    EOS
  end

  test do
    assert_match "plyfs 0.5.0", shell_output("#{bin}/plyfs --version")
    assert_match "cowgit", shell_output("#{bin}/cowgit --version")
    assert_match "cowgit", shell_output("#{bin}/git-cow --version")

    mcp_out = pipe_output("#{bin}/cowgit mcp", "{\"jsonrpc\":\"2.0\",\"id\":1,\"method\":\"tools/list\"}\n")
    assert_match "sandbox_create", mcp_out
    assert_match "worktree_remove", mcp_out
  end
end
