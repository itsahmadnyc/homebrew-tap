class Procly < Formula
  desc "Process manager with a web panel, health checks and alerts"
  homepage "https://github.com/itsahmadnyc/procly"
  version "0.4.2" # older Homebrew reads "64" from linux_arm64 in the URL; newer audits call this redundant
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.4.2/procly_darwin_arm64.tar.gz"
      sha256 "06ff58cd317d3d7ddde2c9c394400f3cf84082980b02d571caa9d31122cb34af"
    end
    on_intel do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.4.2/procly_darwin_amd64.tar.gz"
      sha256 "273b8195f0d4fcff00a58ccb57bce4d6e3098925f2db4064407f76e94be05343"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.4.2/procly_linux_arm64.tar.gz"
      sha256 "482329016d8537e2236cbaf8661c8a661e9676f5029eddd6e2313689f3434cdb"
    end
    on_intel do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.4.2/procly_linux_amd64.tar.gz"
      sha256 "ddb60b5fa55667f083bea314507ef881843acc0a0710318aa3899dbecd76626c"
    end
  end

  def install
    bin.install "procly"
  end

  test do
    assert_match "procly #{version}", shell_output("#{bin}/procly version")
  end
end
