class Ws < Formula
  desc "Command-line client for Windshift work management and test tracking"
  homepage "https://windshift.sh"
  version "0.9.5"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/Windshiftapp/windshift/releases/download/v#{version}/ws-v#{version}-darwin-amd64.tar.gz"
      sha256 "193b8cff9f264ab678eea1e279c59deea1a5d96cfbf6d60534d9ad1bd84ebbf0"
    end

    if Hardware::CPU.arm?
      url "https://github.com/Windshiftapp/windshift/releases/download/v#{version}/ws-v#{version}-darwin-arm64.tar.gz"
      sha256 "d354140361492120dc188a472cfe4aa36aa8b26a3b34580cb27ae3e7046a5cfc"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/Windshiftapp/windshift/releases/download/v#{version}/ws-v#{version}-linux-amd64.tar.gz"
      sha256 "2fd2a5cde01ac1e178cfd12db800cc8a69c8e04eff97ff553ba1e9126ace1a0d"
    end

    if Hardware::CPU.arm?
      url "https://github.com/Windshiftapp/windshift/releases/download/v#{version}/ws-v#{version}-linux-arm64.tar.gz"
      sha256 "1600e5d529d697a37b0f15dec2a19c2166a9f1a59aed60f2512a2bf10142c274"
    end
  end

  def install
    bin.install "ws"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ws version")
  end
end
