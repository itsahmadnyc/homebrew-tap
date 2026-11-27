class Procly < Formula
  desc "Process manager with a web panel, health checks and alerts"
  homepage "https://github.com/itsahmadnyc/procly"
  version "0.5.4" # older Homebrew reads "64" from linux_arm64 in the URL; newer audits call this redundant
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.5.4/procly_darwin_arm64.tar.gz"
      sha256 "300c78e9005ab2ad7ad0b44ee39918187f62e0562645a3839ff1ce57c619e13d"
    end
    on_intel do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.5.4/procly_darwin_amd64.tar.gz"
      sha256 "a389813a80608c39838fea520c967af7463070cdbb53c0fbac42655d09942799"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.5.4/procly_linux_arm64.tar.gz"
      sha256 "3eb9633bc37a193da6dc2e4bb4df8e6a600eb59adbfd36059f771918327cfdbe"
    end
    on_intel do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.5.4/procly_linux_amd64.tar.gz"
      sha256 "ca453114f8ed3eed5e635e8a826fa20675d7a6992e5b3217ebddd5b4c305ee15"
    end
  end

  def install
    bin.install "procly"
  end

  test do
    assert_match "procly #{version}", shell_output("#{bin}/procly version")
  end
end
