# Source of truth for Formula/garm.rb in jindrichskupa/homebrew-tap.
# The `tap` job in .github/workflows/release.yml copies it there on every tag,
# rewriting version and sha256 values from GoReleaser's checksums.txt.
# Edit it here, not in the tap.
class Garm < Formula
  desc "Per-agent cloud credential broker with allowlists, TTLs, JIT approval, and kill-switch"
  homepage "https://github.com/jindrichskupa/garm"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jindrichskupa/garm/releases/download/v#{version}/garm_#{version}_darwin_arm64.tar.gz"
      sha256 "5163710ebad55d26c64fafbb7307d57bb15e19ed5630eff5ef1c48adc59de216"
    else
      url "https://github.com/jindrichskupa/garm/releases/download/v#{version}/garm_#{version}_darwin_amd64.tar.gz"
      sha256 "0bbc07f0d8c0bb250054c8c620ca40ccb92166a34c805a1b227967654c9f6ee5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jindrichskupa/garm/releases/download/v#{version}/garm_#{version}_linux_arm64.tar.gz"
      sha256 "f972c0e9d6ceaa504700c5e7dea3c8834c55c7ea7d16d9244998c2370d9e4343"
    else
      url "https://github.com/jindrichskupa/garm/releases/download/v#{version}/garm_#{version}_linux_amd64.tar.gz"
      sha256 "56f2529d9ba6664c752973c12744575600f1ec1b2b5f461d4f897e7cee1c4347"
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
