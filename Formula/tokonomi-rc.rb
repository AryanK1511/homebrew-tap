class TokonomiRc < Formula
  desc "Self-hosted dashboard for AI coding activity"
  homepage "https://github.com/AryanK1511/tokonomi"
  version "0.1.0-rc.6"
  license "MIT"
  conflicts_with "aryank1511/tap/tokonomi", because: "both install the tokonomi command"

  on_macos do
    on_arm do
      url "https://github.com/AryanK1511/tokonomi/releases/download/v0.1.0-rc.6/tokonomi-macos-arm64.tar.gz"
      sha256 "477b1dbb9f322c480b457263c079c328466a648c457244a017b2c848eac02094"
    end
    on_intel do
      url "https://github.com/AryanK1511/tokonomi/releases/download/v0.1.0-rc.6/tokonomi-macos-x64.tar.gz"
      sha256 "dda0a99fdef68601589508949b88bddcf9a4e714b64c7f157c555116241e9f48"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AryanK1511/tokonomi/releases/download/v0.1.0-rc.6/tokonomi-linux-arm64.tar.gz"
      sha256 "80dd7adbeed80f79480792b598fd62395bd752b67a5abee9cdcf822faa159360"
    end
    on_intel do
      url "https://github.com/AryanK1511/tokonomi/releases/download/v0.1.0-rc.6/tokonomi-linux-x64.tar.gz"
      sha256 "afd0285b5e8c87500e5403b128827d8b52d679d9a7dfc667de0d89203a51349b"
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
