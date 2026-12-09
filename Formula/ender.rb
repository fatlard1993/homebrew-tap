class Ender < Formula
  desc "Minecraft instances, mods and servers from the command line"
  homepage "https://github.com/fatlard1993/ender-launcher"
  version "0.4.8"
  license "MIT"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.4.8/ender-darwin-arm64"
      sha256 "a4833c45fc1808424a8dd1ceceedb4f5984533a16929a3e777f3b163d892ab33"
    end
    on_intel do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.4.8/ender-darwin-x64"
      sha256 "706e94ee1298dbe628362f035e882b9f0a5013869437df2f4a8b7d1429b90e2e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.4.8/ender-linux-arm64"
      sha256 "602ec5ddcfd449d9cd14d1eafeee16a44b3a3592b2e24e10f50c677d2bbaee59"
    end
    on_intel do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.4.8/ender-linux-x64"
      sha256 "981d208c0cd7f94bb9a8ae4241a9f6c2b38576db27af5c4619ca7926188861f1"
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
