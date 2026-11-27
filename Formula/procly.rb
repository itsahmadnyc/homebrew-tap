class Procly < Formula
  desc "Process manager with a web panel, health checks and alerts"
  homepage "https://github.com/itsahmadnyc/procly"
  version "0.4.6" # older Homebrew reads "64" from linux_arm64 in the URL; newer audits call this redundant
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.4.6/procly_darwin_arm64.tar.gz"
      sha256 "6de9e6dd66fbff479b04944dfdc163684baeabb515e1e5eca3021975e1dff274"
    end
    on_intel do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.4.6/procly_darwin_amd64.tar.gz"
      sha256 "5ed756bd704e9dca374d25dc27ad1590a229bd0c94ddabb0069aeb9eaceee54b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.4.6/procly_linux_arm64.tar.gz"
      sha256 "ee065bf345773806d2dde6c53aa864196fd6f9b574a5cef970b00c92bdba2412"
    end
    on_intel do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.4.6/procly_linux_amd64.tar.gz"
      sha256 "71cc521815fa74b02bf6bec0e4a08dc18a506e831691fa97fdc35bc8e16ec0a0"
    end
  end

  def install
    bin.install "procly"
  end

  test do
    assert_match "procly #{version}", shell_output("#{bin}/procly version")
  end
end
