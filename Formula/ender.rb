class Ender < Formula
  desc "Minecraft instances, mods and servers from the command line"
  homepage "https://github.com/fatlard1993/ender-launcher"
  version "0.5.5"
  license "MIT"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.5.5/ender-darwin-arm64"
      sha256 "28879c218545f044ecdc859596be9a8149f3ba91c8b04be43c8ac1ce762a58dd"
    end
    on_intel do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.5.5/ender-darwin-x64"
      sha256 "176e5e9d8f0a4d28d1824f0b4347579d839a7cd3b515e20330e54cd20054ac7b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.5.5/ender-linux-arm64"
      sha256 "c088665efc2432b5176f4f52d72fee023557e84c4a56cae72a62419e7892b94a"
    end
    on_intel do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.5.5/ender-linux-x64"
      sha256 "599ab37301e982ec547e32c4650bde183be55390ea0bf4540bdf30396e4ccf03"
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
