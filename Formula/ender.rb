class Ender < Formula
  desc "Minecraft instances, mods and servers from the command line"
  homepage "https://github.com/fatlard1993/ender-launcher"
  version "0.4.5"
  license "MIT"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.4.5/ender-darwin-arm64"
      sha256 "400bcbfaf04e957fb0b3e36ad7e1255065767ec6c17d396648e62f03764e5d80"
    end
    on_intel do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.4.5/ender-darwin-x64"
      sha256 "3ab0de2369017a7d7d95754884dd9e98462fa82365d6cc4a894de11681c77be9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.4.5/ender-linux-arm64"
      sha256 "2dc6d41b6229a77eef04c2d6ef9dfa07ae4a3993c262b08af38fbfbc5a68eb5c"
    end
    on_intel do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.4.5/ender-linux-x64"
      sha256 "1b5595b577fcf7199877ed6b11b26eecf1dc1cefd6a79e87ddd5770f12564212"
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
