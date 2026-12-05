class Ender < Formula
  desc "Minecraft instances, mods and servers from the command line"
  homepage "https://github.com/fatlard1993/ender-launcher"
  version "0.4.4"
  license "MIT"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.4.4/ender-darwin-arm64"
      sha256 "84477216da87ed64dee353f8b356ed7fcce1d025cf383b8e5efd122a59fe7e74"
    end
    on_intel do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.4.4/ender-darwin-x64"
      sha256 "a34d6ac10eef8719aac5ac338ac940b89176e8521837587149b12bdcaa653f7b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.4.4/ender-linux-arm64"
      sha256 "c1fffc934d6963306abad1762c7c49756335e95a4321b44b86296b8140811343"
    end
    on_intel do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.4.4/ender-linux-x64"
      sha256 "3f1c1d31443828fb0426614862fe12571cabb08b3c94c5f7ad1eb87cef609ca6"
    end
  end

  def install
    bin.install Dir["ender-*"].first => "ender"
  end

  def caveats
    <<~EOS
      Start with: ender new survival, then ender launch
      ender desktop adds an Ender icon to your app menu that opens ender web.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ender --version")
  end
end
