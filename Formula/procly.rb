class Procly < Formula
  desc "Process manager with a web panel, health checks and alerts"
  homepage "https://github.com/itsahmadnyc/procly"
  version "0.3.1" # older Homebrew reads "64" from linux_arm64 in the URL; newer audits call this redundant
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.3.1/procly_darwin_arm64.tar.gz"
      sha256 "27d16b73bb30bf060eea09b6168353d147fd7ef4eb5c34be62fdf2b4b7c2453e"
    end
    on_intel do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.3.1/procly_darwin_amd64.tar.gz"
      sha256 "2185f629b18a5a599591541e82539a8c9d15b06d0022f8498b1e4832d1e03c1b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.3.1/procly_linux_arm64.tar.gz"
      sha256 "f61ff0522b2752ee0dcddf422e661735b9357e7fdf936efdbb88a5e229b46dd2"
    end
    on_intel do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.3.1/procly_linux_amd64.tar.gz"
      sha256 "1e6f993acd332937561b072bdcf113fde473083fc2d94e7c257952414bea2ddb"
    end
  end

  def install
    bin.install "procly"
  end

  test do
    assert_match "procly #{version}", shell_output("#{bin}/procly version")
  end
end
