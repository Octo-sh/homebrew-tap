class OctoCli < Formula
  desc "Execution intelligence engine for software repositories and AI agents"
  homepage "https://github.com/Octo-sh/Octo-CLI"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Octo-sh/Octo-CLI/releases/download/v2.0.0/octo_v2.0.0_darwin_arm64.tar.gz"
      sha256 "b5ec203e4bf1539d14754e6df85eb208cacef7c88444f9858bd6f990c9e0e7fd"
    else
      url "https://github.com/Octo-sh/Octo-CLI/releases/download/v2.0.0/octo_v2.0.0_darwin_amd64.tar.gz"
      sha256 "0bb79920f69184ac7808c30981d02788e87c291b7603440c5b76708e26bf9514"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Octo-sh/Octo-CLI/releases/download/v2.0.0/octo_v2.0.0_linux_arm64.tar.gz"
      sha256 "8803f6fdc76f7e8804a0fbade90cbf613c5c5e5d4825ed1335eeb001811af1da"
    else
      url "https://github.com/Octo-sh/Octo-CLI/releases/download/v2.0.0/octo_v2.0.0_linux_amd64.tar.gz"
      sha256 "363133c6722b303199fb057924e56560fe7c35f5223704efc54e5e50dfd1074b"
    end
  end

  def install
    bin.install "octo"
  end

  test do
    system bin/"octo", "--version"
  end
end
