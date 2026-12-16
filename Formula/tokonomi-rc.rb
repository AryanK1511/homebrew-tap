class TokonomiRc < Formula
  desc "Self-hosted dashboard for AI coding activity"
  homepage "https://github.com/AryanK1511/tokonomi"
  version "0.1.0-rc.5"
  license "MIT"
  conflicts_with "aryank1511/tap/tokonomi", because: "both install the tokonomi command"

  on_macos do
    on_arm do
      url "https://github.com/AryanK1511/tokonomi/releases/download/v0.1.0-rc.5/tokonomi-macos-arm64.tar.gz"
      sha256 "4e1f900c6db61285dbe1e5915ec9413f12c9be2a8d137d31fee7b9bbf493e523"
    end
    on_intel do
      url "https://github.com/AryanK1511/tokonomi/releases/download/v0.1.0-rc.5/tokonomi-macos-x64.tar.gz"
      sha256 "c19851492e1088da999a9baa1708de87bdeca5a47e885f5b7dc6dd91b4c84a03"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AryanK1511/tokonomi/releases/download/v0.1.0-rc.5/tokonomi-linux-arm64.tar.gz"
      sha256 "1c488860d858881b9d60438c4038189e21ee0a409c2af315434d0fbf01ee947c"
    end
    on_intel do
      url "https://github.com/AryanK1511/tokonomi/releases/download/v0.1.0-rc.5/tokonomi-linux-x64.tar.gz"
      sha256 "a462d6a0aedac36094a8539014de2c3a7378e5acd063b54797d981c3db83c22c"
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
