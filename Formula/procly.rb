class Procly < Formula
  desc "Process manager with a web panel, health checks and alerts"
  homepage "https://github.com/itsahmadnyc/procly"
  version "0.5.2" # older Homebrew reads "64" from linux_arm64 in the URL; newer audits call this redundant
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.5.2/procly_darwin_arm64.tar.gz"
      sha256 "e8b51965e4b731ad3f59f5ed27122d199c82876c73333da938268aa89c5e36bf"
    end
    on_intel do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.5.2/procly_darwin_amd64.tar.gz"
      sha256 "34896b4f580c493d57735c73e2941de85a0973a5f3f7784cb9917a16b82d4605"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.5.2/procly_linux_arm64.tar.gz"
      sha256 "2cefac59f81726adf20bc154307b436715066461b7bef0f47dbf7d9d4049998f"
    end
    on_intel do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.5.2/procly_linux_amd64.tar.gz"
      sha256 "ee06c07ed8ff87adbf1840f9c7ba6e592654f1708fbb04931d951bf63365f107"
    end
  end

  def install
    bin.install "procly"
  end

  test do
    assert_match "procly #{version}", shell_output("#{bin}/procly version")
  end
end
