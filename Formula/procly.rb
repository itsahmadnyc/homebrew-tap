class Procly < Formula
  desc "Process manager with a web panel, health checks and alerts"
  homepage "https://github.com/itsahmadnyc/procly"
  version "0.5.0" # older Homebrew reads "64" from linux_arm64 in the URL; newer audits call this redundant
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.5.0/procly_darwin_arm64.tar.gz"
      sha256 "844c1848511cc1b6b36e1a0ddeed0716363211d929804ed053dbd16c0428fa89"
    end
    on_intel do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.5.0/procly_darwin_amd64.tar.gz"
      sha256 "fd8b8b980987df1470c98c66a9e1147abcc085dbf0230d2aff6a49a95148a7fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.5.0/procly_linux_arm64.tar.gz"
      sha256 "9c84f987f810844c42ba7bcfc56d50a0ea7b992dc34ec7c3c1a2262f3b526ca9"
    end
    on_intel do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.5.0/procly_linux_amd64.tar.gz"
      sha256 "1ba217cf64c39b14d34c8de4b3e714478ac1e4b3800884b17756badc16febc09"
    end
  end

  def install
    bin.install "procly"
  end

  test do
    assert_match "procly #{version}", shell_output("#{bin}/procly version")
  end
end
