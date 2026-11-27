class Procly < Formula
  desc "Process manager with a web panel, health checks and alerts"
  homepage "https://github.com/itsahmadnyc/procly"
  version "0.4.5" # older Homebrew reads "64" from linux_arm64 in the URL; newer audits call this redundant
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.4.5/procly_darwin_arm64.tar.gz"
      sha256 "3a9feea002d56d2ef0a7a003853ec87d1a161241560a7ac0365850b9938172ff"
    end
    on_intel do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.4.5/procly_darwin_amd64.tar.gz"
      sha256 "055f858163e294522066ccdc99f591727b0abb0e289981e2cf815c5966414a36"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.4.5/procly_linux_arm64.tar.gz"
      sha256 "0be41e357fb2b7687ec23daa871053865e8fd23b1fcbf725699dcaf27b51b5a0"
    end
    on_intel do
      url "https://github.com/itsahmadnyc/procly/releases/download/v0.4.5/procly_linux_amd64.tar.gz"
      sha256 "1b1c9f8a90f3512b319029b657f06c2394fbd9dc817ba26a1ec5d8c1ff26df99"
    end
  end

  def install
    bin.install "procly"
  end

  test do
    assert_match "procly #{version}", shell_output("#{bin}/procly version")
  end
end
