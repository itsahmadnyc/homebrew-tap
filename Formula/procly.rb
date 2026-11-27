class Procly < Formula
  desc "Process manager with a web panel, health checks and alerts"
  homepage "https://github.com/itsahmadnyc/procly"
  version "0.4.7" # older Homebrew reads "64" from linux_arm64 in the URL; newer audits call this redundant
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.4.7/procly_darwin_arm64.tar.gz"
      sha256 "fb54514957fec1073ffb6bff61a46fbbd774acfe5064ea7bd0e8681253e35d2b"
    end
    on_intel do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.4.7/procly_darwin_amd64.tar.gz"
      sha256 "e43d1e861e6c9d28d87a4dffda430f81fdb51a8cefa0a9101eefcc2ab1780685"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.4.7/procly_linux_arm64.tar.gz"
      sha256 "5f60be47016afcbe8fb81f65caaa8218c678d6238a8156f6c7393188c9c116d3"
    end
    on_intel do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.4.7/procly_linux_amd64.tar.gz"
      sha256 "c89a71098480f1cbd2979e158bf349e68500d86a27c64309c3e0ba412244983c"
    end
  end

  def install
    bin.install "procly"
  end

  test do
    assert_match "procly #{version}", shell_output("#{bin}/procly version")
  end
end
