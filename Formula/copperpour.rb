class Copperpour < Formula
  desc "AI-assisted PCB design MCP server for KiCad"
  homepage "https://github.com/Copperpour/Copperpour"
  version "0.22.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Copperpour/Copperpour/releases/download/v#{version}/copperpour-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "cb05fbd4b03c40859e724fd9d7e193412bc6200f341a707ea1916bab0673d8e3"
    end
    on_intel do
      url "https://github.com/Copperpour/Copperpour/releases/download/v#{version}/copperpour-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "9b63675cf1ff90f0f14bbeac1855879471433747cfd02ded7a65953bf7f6e0d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Copperpour/Copperpour/releases/download/v#{version}/copperpour-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f1632a164234d365e6e8db57468f1cc2183089cc9eed05fce98a75fd555b901b"
    end
    on_intel do
      url "https://github.com/Copperpour/Copperpour/releases/download/v#{version}/copperpour-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3e082cd856a8bff93f1a6adaa5d40fc8c26448ffd571bc4f96e9b4c556204832"
    end
  end

  def install
    bin.install "copperpour"
  end

  test do
    assert_match "copperpour #{version}", shell_output("#{bin}/copperpour --version")
  end
end
