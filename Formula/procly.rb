class Procly < Formula
  desc "Process manager with a web panel, health checks and alerts"
  homepage "https://github.com/itsahmadnyc/procly"
  version "0.4.4" # older Homebrew reads "64" from linux_arm64 in the URL; newer audits call this redundant
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.4.4/procly_darwin_arm64.tar.gz"
      sha256 "8645c144537f4515c1368b9ef1cebac7cc72e98089e6ec6868a5f8c71c458438"
    end
    on_intel do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.4.4/procly_darwin_amd64.tar.gz"
      sha256 "2200a6c429133181909ee4b7fd53a528f9b8f58f22c886b0711de3b92060ac8c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.4.4/procly_linux_arm64.tar.gz"
      sha256 "fe008d583c1125c76873d61936afb39845e415606009dadf5eb199b704c2297b"
    end
    on_intel do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.4.4/procly_linux_amd64.tar.gz"
      sha256 "cd3f18b75513c34f99e32b28bba9b3aacaa30790029f6c91f0d74338dbe2d2f2"
    end
  end

  def install
    bin.install "procly"
  end

  test do
    assert_match "procly #{version}", shell_output("#{bin}/procly version")
  end
end
