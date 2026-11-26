class Procly < Formula
  desc "Process manager with a web panel, health checks and alerts"
  homepage "https://github.com/itsahmadnyc/procly"
  version "0.4.0" # older Homebrew reads "64" from linux_arm64 in the URL; newer audits call this redundant
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.4.0/procly_darwin_arm64.tar.gz"
      sha256 "d92c3ea0148cd816f7b7b60c37431d2fe45cc1b980825d07d035d2b830a5e038"
    end
    on_intel do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.4.0/procly_darwin_amd64.tar.gz"
      sha256 "dac826412c158a4f28172a57732d1f4c40d6e200845fa0c512a8cb55653ddee8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.4.0/procly_linux_arm64.tar.gz"
      sha256 "a1dfc7eb09405b26b4372a93b2b62c73bd522c634a583a4b5e5189a1e96f8734"
    end
    on_intel do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.4.0/procly_linux_amd64.tar.gz"
      sha256 "98756f2b319958ee126a5efbdf4d9ec8df500b4668fcbc52ce4778fa37d39058"
    end
  end

  def install
    bin.install "procly"
  end

  test do
    assert_match "procly #{version}", shell_output("#{bin}/procly version")
  end
end
