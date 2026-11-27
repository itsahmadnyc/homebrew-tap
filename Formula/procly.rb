class Procly < Formula
  desc "Process manager with a web panel, health checks and alerts"
  homepage "https://github.com/itsahmadnyc/procly"
  version "0.5.3" # older Homebrew reads "64" from linux_arm64 in the URL; newer audits call this redundant
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.5.3/procly_darwin_arm64.tar.gz"
      sha256 "ea0f3a3d992a8fee239a01334e7aeb3da868334c165ff6f0d747c4c8606abe48"
    end
    on_intel do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.5.3/procly_darwin_amd64.tar.gz"
      sha256 "f9aa5a2100ced92beef3fbe5e5e5830924a4fa3850fdb0d58cfbbb995add51e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.5.3/procly_linux_arm64.tar.gz"
      sha256 "c018c0d9ab805dc37af476934bfbc37919e44cc68568d07ad3f52df4e9f3a4ed"
    end
    on_intel do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.5.3/procly_linux_amd64.tar.gz"
      sha256 "fad8761c338a55ffe04c44953a3fc0cb2ed038b62dafbd22687a4f9f92712925"
    end
  end

  def install
    bin.install "procly"
  end

  test do
    assert_match "procly #{version}", shell_output("#{bin}/procly version")
  end
end
