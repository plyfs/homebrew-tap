# PlyFS Homebrew Tap

Official Homebrew tap for [**PlyFS**](https://github.com/plyfs/plyfs) and **CowGit** (`cowgit` / `git-cow`, pure MIT).

- **macOS (`13.0+` Universal `arm64` + `x86_64`)**: `plyfs` / `plyfs-inspect` (28+ zero-extract formats) + `cowgit` / `git-cow` (native APFS `clonefile(2)` CoW Git sandboxes & worktrees + 11-tool MCP server)
- **Linux (`x86_64` / `aarch64` static via Linuxbrew)**: FUSE3 mounter (`plyfs`, `plyfs-fuse-ro`, `plyfs-fuse-overlay`, `plyfs-daemon`, `plyfs-ctl`), `plyfs-inspect`, and `cowgit` / `git-cow`

## Install

```bash
brew install plyfs/tap/plyfs
# or install directly via the CowGit alias:
brew install plyfs/tap/cowgit
```

Or tap first:

```bash
brew tap plyfs/tap
brew install plyfs
```

## Verify

```bash
plyfs --version
cowgit --version
git cow --version
plyfs doctor
```
