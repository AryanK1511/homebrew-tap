class TokonomiRc < Formula
  desc "Self-hosted dashboard for AI coding activity"
  homepage "https://github.com/AryanK1511/tokonomi"
  version "0.1.0-rc.4"
  license "MIT"
  conflicts_with "aryank1511/tap/tokonomi", because: "both install the tokonomi command"

  on_macos do
    on_arm do
      url "https://github.com/AryanK1511/tokonomi/releases/download/v0.1.0-rc.4/tokonomi-macos-arm64.tar.gz"
      sha256 "31332febb9ca8e872c79c3b5f610985468ef18112ef11854d793c31c1f3dd9aa"
    end
    on_intel do
      url "https://github.com/AryanK1511/tokonomi/releases/download/v0.1.0-rc.4/tokonomi-macos-x64.tar.gz"
      sha256 "75ef136540f1ebf309b5fe214d9fc365c7d1f51fdf9abe318a2da8f7222c1134"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AryanK1511/tokonomi/releases/download/v0.1.0-rc.4/tokonomi-linux-arm64.tar.gz"
      sha256 "90ce7bca65e2a65192bcf1ac6878cb48c8c25ed7b25773d69e5cb62c16485db9"
    end
    on_intel do
      url "https://github.com/AryanK1511/tokonomi/releases/download/v0.1.0-rc.4/tokonomi-linux-x64.tar.gz"
      sha256 "fc4824be35bc955c5357c2dede546e970f7a3c126c6ae5d9a1c6b9b69689c438"
    end
  end

  def install
    bin.install "tokonomi"
    libexec.install "release.json"
  end

  test do
    assert_match "tokonomi #{version} (", shell_output("#{bin}/tokonomi --version")
  end
end
