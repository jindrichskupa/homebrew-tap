# Source of truth for Formula/garm.rb in jindrichskupa/homebrew-tap.
# The `tap` job in .github/workflows/release.yml copies it there on every tag,
# rewriting version and sha256 values from GoReleaser's checksums.txt.
# Edit it here, not in the tap.
class Garm < Formula
  desc "Per-agent cloud credential broker with allowlists, TTLs, JIT approval, and kill-switch"
  homepage "https://github.com/jindrichskupa/garm"
  version "0.1.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jindrichskupa/garm/releases/download/v#{version}/garm_#{version}_darwin_arm64.tar.gz"
      sha256 "68782051ee5287c98aad63cf1840c0c9d99a7b157a00d81c4996a6ee9e9a54f9"
    else
      url "https://github.com/jindrichskupa/garm/releases/download/v#{version}/garm_#{version}_darwin_amd64.tar.gz"
      sha256 "208d509e85fbcf1429558abb7b5906dd5c02c1cee09633dd794c72d7b8eedc52"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jindrichskupa/garm/releases/download/v#{version}/garm_#{version}_linux_arm64.tar.gz"
      sha256 "5f4fcbf4f88b384f169ff12e3eadcb80337b6c5c6043203a108c5de95cd1df49"
    else
      url "https://github.com/jindrichskupa/garm/releases/download/v#{version}/garm_#{version}_linux_amd64.tar.gz"
      sha256 "855c1d4e5322309f1adf05be4c185039813d3a6cd09a54fca10cd90fc1fe3f05"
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
