class Ender < Formula
  desc "Minecraft instances, mods and servers from the command line"
  homepage "https://github.com/fatlard1993/ender-launcher"
  version "0.4.6"
  license "MIT"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.4.6/ender-darwin-arm64"
      sha256 "d23be843ce98c6d5db0fffe93d4bee51d6f5883b5fbc190e273ddadabcd61d5d"
    end
    on_intel do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.4.6/ender-darwin-x64"
      sha256 "0a3c368763792be93700327b8d840f703aeba9d629cf2598b50ba012aaeec6e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.4.6/ender-linux-arm64"
      sha256 "9fef3434ec451583060f8199147ce3ddccb608c5d3d2d00caca3283f35d19231"
    end
    on_intel do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.4.6/ender-linux-x64"
      sha256 "6057bb0ded0658b2a51b4a5b92d58bcc47c6a9326245a013f3dc8611a18c9113"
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
