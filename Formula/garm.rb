# Source of truth for Formula/garm.rb in jindrichskupa/homebrew-tap.
# The `tap` job in .github/workflows/release.yml copies it there on every tag,
# rewriting version and sha256 values from GoReleaser's checksums.txt.
# Edit it here, not in the tap.
class Garm < Formula
  desc "Per-agent cloud credential broker with allowlists, TTLs, JIT approval, and kill-switch"
  homepage "https://github.com/jindrichskupa/garm"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jindrichskupa/garm/releases/download/v#{version}/garm_#{version}_darwin_arm64.tar.gz"
      sha256 "d115a1260c7d7d798c057058039238c00e72bd2e9686f2eb1f2967980f943040"
    else
      url "https://github.com/jindrichskupa/garm/releases/download/v#{version}/garm_#{version}_darwin_amd64.tar.gz"
      sha256 "73eef4a8a0a181f10d4e67696369aecddf9b4c99725aa5fbcc8289456899ac62"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jindrichskupa/garm/releases/download/v#{version}/garm_#{version}_linux_arm64.tar.gz"
      sha256 "bdd3aca3dccb142d6224fd923ae47c1218ea316d7933402eb81a5afea08dc0d4"
    else
      url "https://github.com/jindrichskupa/garm/releases/download/v#{version}/garm_#{version}_linux_amd64.tar.gz"
      sha256 "7e03f3eea426d61d74102530df0827e9231bb143e4b5bffaa3d399a0dfca9bb6"
    end
  end

  def install
    bin.install "garm"
  end

  service do
    run [opt_bin/"garm", "serve"]
    keep_alive true
    log_path var/"log/garm.log"
    error_log_path var/"log/garm.log"
  end

  def caveats
    <<~EOS
      Initialize a starter config (~/.config/garm/config.yaml):

        garm init                    # for credsd
        garm init --backend aws-cli  # for classic ~/.aws profiles

      Run the broker daemon in the background via Homebrew services:

        brew services start garm

      Then open the live TUI dashboard or wrap your coding agent:

        garm ui
        garm run -- claude
    EOS
  end

  test do
    assert_match "garm version", shell_output("#{bin}/garm --version")
  end
end
