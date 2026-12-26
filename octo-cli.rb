class OctoCli < Formula
  desc "Execution intelligence engine for software repositories and AI agents"
  homepage "https://github.com/Octo-sh/Octo-CLI"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Octo-sh/Octo-CLI/releases/download/v2.0.1/octo_v2.0.1_darwin_arm64.tar.gz"
      sha256 "776a389d63e2a11de985df46034d1bebb074caaf948996972bb7e1784cff6baa"
    else
      url "https://github.com/Octo-sh/Octo-CLI/releases/download/v2.0.1/octo_v2.0.1_darwin_amd64.tar.gz"
      sha256 "c1311f264726a9bfa4d5c5ee2d4ff0b1e866cfb6c5f381699f1d6e78680aed8d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Octo-sh/Octo-CLI/releases/download/v2.0.1/octo_v2.0.1_linux_arm64.tar.gz"
      sha256 "27f0c7d176dad98cc5912699f4786d7491ec8b305c9f7b5320d2194261f19732"
    else
      url "https://github.com/Octo-sh/Octo-CLI/releases/download/v2.0.1/octo_v2.0.1_linux_amd64.tar.gz"
      sha256 "513e008cbab9ff55b43f0234623b66d19185444b860c325e424535a57c6220fd"
    end
  end

  def install
    bin.install "octo"
  end

  test do
    system bin/"octo", "--version"
  end
end
