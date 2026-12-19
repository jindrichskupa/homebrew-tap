# Source of truth for Formula/garm.rb in jindrichskupa/homebrew-tap.
# The `tap` job in .github/workflows/release.yml copies it there on every tag,
# rewriting version and sha256 values from GoReleaser's checksums.txt.
# Edit it here, not in the tap.
class Garm < Formula
  desc "Per-agent cloud credential broker with allowlists, TTLs, JIT approval, and kill-switch"
  homepage "https://github.com/jindrichskupa/garm"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jindrichskupa/garm/releases/download/v#{version}/garm_#{version}_darwin_arm64.tar.gz"
      sha256 "d2e7d52ad60316ce80ecf23437bac57e94af5e64284b946bda52a5037a624424"
    else
      url "https://github.com/jindrichskupa/garm/releases/download/v#{version}/garm_#{version}_darwin_amd64.tar.gz"
      sha256 "959b2f5f3bf3b966d16294590d38f19b1a2e514a76d583a1175e09849d94e9fb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jindrichskupa/garm/releases/download/v#{version}/garm_#{version}_linux_arm64.tar.gz"
      sha256 "a5d72a84339fb3bdf2f68a78819db5dd1bd55e1809e2b9f4f7599d4b206828ea"
    else
      url "https://github.com/jindrichskupa/garm/releases/download/v#{version}/garm_#{version}_linux_amd64.tar.gz"
      sha256 "7302edbbd511fb4743b0957969b38e16faa8d5e0f9dd4809a1a63649f50cc1ef"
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
