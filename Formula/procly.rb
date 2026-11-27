class Procly < Formula
  desc "Process manager with a web panel, health checks and alerts"
  homepage "https://github.com/itsahmadnyc/procly"
  version "0.5.1" # older Homebrew reads "64" from linux_arm64 in the URL; newer audits call this redundant
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.5.1/procly_darwin_arm64.tar.gz"
      sha256 "d2adfdae95eef2bdc2928588cb14a6ff1fc1688033ae82d850c16c8113093002"
    end
    on_intel do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.5.1/procly_darwin_amd64.tar.gz"
      sha256 "70ab6c58767abf4ce34a54f5f06b8046ea30007f313b53da96dea17dc4ff70e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.5.1/procly_linux_arm64.tar.gz"
      sha256 "d09694549c146c2ea66e314cd793ab13cca8f53480466a934058bfde17cf7a59"
    end
    on_intel do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.5.1/procly_linux_amd64.tar.gz"
      sha256 "18d6ca0ea5f4209c7a4ae7ee9aa9c33f04f6b4dab07999a2885fc8c511ecc135"
    end
  end

  def install
    bin.install "procly"
  end

  test do
    assert_match "procly #{version}", shell_output("#{bin}/procly version")
  end
end
