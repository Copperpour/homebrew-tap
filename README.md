# Homebrew tap for Copperpour

Install the standalone [Copperpour](https://github.com/Copperpour/Copperpour) MCP server
for KiCad 10 and 11 on macOS or Linux:

```bash
brew install copperpour/tap/copperpour
```

Or tap first:

```bash
brew tap copperpour/tap
brew install copperpour
```

Upgrade to the latest release:

```bash
brew upgrade copperpour
```

Verify the installation:

```bash
copperpour --version
```

`Formula/copperpour.rb` is updated automatically when a stable release is published in
[Copperpour/Copperpour](https://github.com/Copperpour/Copperpour/releases), using the
published `x86_64` and `aarch64` release tarballs for macOS and Linux.

KiCad 10 or 11 must be installed separately for IPC PCB editing and `kicad-cli` exports. See
the [Copperpour README](https://github.com/Copperpour/Copperpour#readme) for MCP client
configuration.
