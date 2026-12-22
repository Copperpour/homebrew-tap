class Copperpour < Formula
  desc "AI-assisted PCB design MCP server for KiCad 10"
  homepage "https://github.com/Copperpour/Copperpour"
  version "0.21.1"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Copperpour/Copperpour/releases/download/v#{version}/copperpour-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "1f3b499133d1c196a696295f935f1e9f481bb409bc56c572e1f2720ca44860a8"
    end
    on_intel do
      url "https://github.com/Copperpour/Copperpour/releases/download/v#{version}/copperpour-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "a1bf30f701e8f4b2de307cfb800597f140c0fe97a217b9341b7cf93956a0027f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Copperpour/Copperpour/releases/download/v#{version}/copperpour-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "01d70ec82a53742ab80efe2f8e87d2d9b696833868b8eeab94a53b2d09ec3ce2"
    end
    on_intel do
      url "https://github.com/Copperpour/Copperpour/releases/download/v#{version}/copperpour-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "869d061df07913f52ad5ca2dd962e5d3c8237b7b82ffac954a0893452df34436"
    end
  end

  def install
    bin.install "copperpour"
  end

  test do
    assert_match "copperpour #{version}", shell_output("#{bin}/copperpour --version")
  end
end
