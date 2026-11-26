class Procly < Formula
  desc "Process manager with a web panel, health checks and alerts"
  homepage "https://github.com/itsahmadnyc/procly"
  version "0.4.1" # older Homebrew reads "64" from linux_arm64 in the URL; newer audits call this redundant
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.4.1/procly_darwin_arm64.tar.gz"
      sha256 "2de6072e40d1be143d42c36ea5a9a21269c13dd60e567ea6e8084e83bba0953c"
    end
    on_intel do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.4.1/procly_darwin_amd64.tar.gz"
      sha256 "a89037d088ec626fe90eb85a789ca5889605496328ffc50119917636b03219a0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.4.1/procly_linux_arm64.tar.gz"
      sha256 "951daa61fbae266ee906d42894fc038e74ed14c7088c8305f99aee7110014fe0"
    end
    on_intel do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.4.1/procly_linux_amd64.tar.gz"
      sha256 "121b6edb46ac9a3ac4e5b2fd9c39cf13823b951b20b76e70d6dc99309c4ad5c2"
    end
  end

  def install
    bin.install "procly"
  end

  test do
    assert_match "procly #{version}", shell_output("#{bin}/procly version")
  end
end
