class Ender < Formula
  desc "Minecraft instances, mods and servers from the command line"
  homepage "https://github.com/fatlard1993/ender-launcher"
  version "0.5.0"
  license "MIT"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.5.0/ender-darwin-arm64"
      sha256 "81a1188c9684f696234aa1f920932a91f26e45369e9a1c1d722beabed4b9ca77"
    end
    on_intel do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.5.0/ender-darwin-x64"
      sha256 "862bd69a6901e7e92a4795c93f1a0348b05f6753df855644f0ee53056e97228b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.5.0/ender-linux-arm64"
      sha256 "d5a67840335ebc49272bacfa66c464dc9d99ee80a878c0e7e0314ec94f40e2a6"
    end
    on_intel do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.5.0/ender-linux-x64"
      sha256 "8b2ea0c28a5ce9831f891a01df615dd3fde263b83844dc1ad5f4f7f44ba52121"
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
