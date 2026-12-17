class Tokonomi < Formula
  desc "Self-hosted dashboard for AI coding activity"
  homepage "https://github.com/AryanK1511/tokonomi"
  version "0.1.0"
  license "MIT"
  conflicts_with "aryank1511/tap/tokonomi-rc", because: "both install the tokonomi command"

  on_macos do
    on_arm do
      url "https://github.com/AryanK1511/tokonomi/releases/download/v0.1.0/tokonomi-macos-arm64.tar.gz"
      sha256 "20ea482b5f08b69d2b60198cdb1f948b8f9ec88e54b4fa550de6f22b250b11b6"
    end
    on_intel do
      url "https://github.com/AryanK1511/tokonomi/releases/download/v0.1.0/tokonomi-macos-x64.tar.gz"
      sha256 "d79dfd304d79b9461bd85372c8e9305008a95c79ede26a6a09ffbe61aa0c7ecb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AryanK1511/tokonomi/releases/download/v0.1.0/tokonomi-linux-arm64.tar.gz"
      sha256 "2006bce3751b5a21e5aa9ca62767188ffef7834e9ab0b52add9924cdf0569af5"
    end
    on_intel do
      url "https://github.com/AryanK1511/tokonomi/releases/download/v0.1.0/tokonomi-linux-x64.tar.gz"
      sha256 "a6639444c95178b80f1f6c6b127f3d9f2f2686cedcb332f9a83c9aefafeaabb2"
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
