class OctoCli < Formula
  desc "Execution intelligence engine for software repositories and AI agents"
  homepage "https://github.com/Octo-sh/Octo-CLI"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Octo-sh/Octo-CLI/releases/download/v2.0.2/octo_v2.0.2_darwin_arm64.tar.gz"
      sha256 "102ca4b5eb7658de641ee617900099fb4239399520376fe1173e6d3e144ef6b1"
    else
      url "https://github.com/Octo-sh/Octo-CLI/releases/download/v2.0.2/octo_v2.0.2_darwin_amd64.tar.gz"
      sha256 "cf197eee75d534813246d061176df2ab420694ac358446985265f7c909682c97"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Octo-sh/Octo-CLI/releases/download/v2.0.2/octo_v2.0.2_linux_arm64.tar.gz"
      sha256 "8cc532d8c8a61e65a3950b148270796dfc1283a41e5fc55b22e3d00ab15a5bdc"
    else
      url "https://github.com/Octo-sh/Octo-CLI/releases/download/v2.0.2/octo_v2.0.2_linux_amd64.tar.gz"
      sha256 "0efe02b0f39aeadf1cb39a870724a85c3be19e2a0c6e5fbebcb1596df50f945c"
    end
  end

  def install
    bin.install "octo"
  end

  test do
    system bin/"octo", "--version"
  end
end
