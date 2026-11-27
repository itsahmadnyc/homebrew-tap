class Procly < Formula
  desc "Process manager with a web panel, health checks and alerts"
  homepage "https://github.com/itsahmadnyc/procly"
  version "0.4.3" # older Homebrew reads "64" from linux_arm64 in the URL; newer audits call this redundant
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.4.3/procly_darwin_arm64.tar.gz"
      sha256 "4b5b753a59eeee3fce6f96a24a8e453427700bce2992f29b733525969bffdfe2"
    end
    on_intel do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.4.3/procly_darwin_amd64.tar.gz"
      sha256 "bac83a5e98ff817740f0a00538aa5c5ed41fb772728d7451ef830b2af36ab6c8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.4.3/procly_linux_arm64.tar.gz"
      sha256 "91e7a6b7eb69c51d87ab62bf3e8400b6f6f62f81ebb67bfc1c1d8393a452baeb"
    end
    on_intel do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.4.3/procly_linux_amd64.tar.gz"
      sha256 "55a8d2c6aa9f3d9918e4b1f7d9d254c7012131fa6d499c18beb11d82b2521b8e"
    end
  end

  def install
    bin.install "procly"
  end

  test do
    assert_match "procly #{version}", shell_output("#{bin}/procly version")
  end
end
