class Procly < Formula
  desc "Process manager with a web panel, health checks and alerts"
  homepage "https://github.com/itsahmadnyc/procly"
  version "0.5.5" # older Homebrew reads "64" from linux_arm64 in the URL; newer audits call this redundant
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.5.5/procly_darwin_arm64.tar.gz"
      sha256 "4bc0ec61874feb5a0540695e9919272fa8fdc3ba81a89b92a7a60bbe381fa66d"
    end
    on_intel do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.5.5/procly_darwin_amd64.tar.gz"
      sha256 "a4ed8d4c3e8a44803905c2d376a7fca8b7ecabcdecf90c1849c08026dc0a580c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.5.5/procly_linux_arm64.tar.gz"
      sha256 "63f33a20978c3f0328e9b13f418f41dffcb61726f4aa4f6a9eb414d1b414887c"
    end
    on_intel do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.5.5/procly_linux_amd64.tar.gz"
      sha256 "9a462a3a1d4f77add18e7538973016a75f3499a6db84162ce6aec1d3190eee8e"
    end
  end

  def install
    bin.install "procly"
  end

  test do
    assert_match "procly #{version}", shell_output("#{bin}/procly version")
  end
end
