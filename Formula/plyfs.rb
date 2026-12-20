# typed: false
# frozen_string_literal: true

class Plyfs < Formula
  desc "Cross-platform VFS mounter and CowGit CoW Git sandboxes"
  homepage "https://plyfs.github.io/"
  url "https://github.com/plyfs/plyfs/releases/download/v0.5.3/plyfs-macos-mit-0.5.3-universal.tar.gz"
  version "0.5.3"
  sha256 "2632705a5bf5a18943c29d42adb9dc6846ec3bdd8906d2e94eedd615c6ed5ef7"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_linux do
    on_intel do
      url "https://github.com/plyfs/plyfs/releases/download/v0.5.3/plyfs-linux-mit-0.5.3-x86_64-static.tar.gz"
      sha256 "de9ffcca5cc36758dd7444bcb93122f306a0a1688feeb723ed63de7be75df4ef"
    end

    on_arm do
      url "https://github.com/plyfs/plyfs/releases/download/v0.5.3/plyfs-linux-mit-0.5.3-aarch64-static.tar.gz"
      sha256 "a9a756c4eb3ae3acc9ac8392ce920ffd8f6e120b860715002c43dcb13ce655e6"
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
    assert_match "plyfs 0.5.3", shell_output("#{bin}/plyfs --version")
    assert_match "cowgit", shell_output("#{bin}/cowgit --version")
    assert_match "cowgit", shell_output("#{bin}/git-cow --version")

    mcp_out = pipe_output("#{bin}/cowgit mcp", "{\"jsonrpc\":\"2.0\",\"id\":1,\"method\":\"tools/list\"}\n")
    assert_match "sandbox_create", mcp_out
    assert_match "worktree_remove", mcp_out
  end
end
