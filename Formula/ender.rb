class Ender < Formula
  desc "Minecraft instances, mods and servers from the command line"
  homepage "https://github.com/fatlard1993/ender-launcher"
  version "0.5.4"
  license "MIT"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.5.4/ender-darwin-arm64"
      sha256 "0ce50a362790e1518e0c28cc3135d05bc632e0c3a785cf831e11a36858abe15e"
    end
    on_intel do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.5.4/ender-darwin-x64"
      sha256 "be1f754b1090b8e0b13545393a300a54f18b7fb59d1d2f091ae2c834719ed852"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.5.4/ender-linux-arm64"
      sha256 "ddce39d11157a5b18a50e6090a3cec24da5b28fe905da651a6cc62f9e662c7ca"
    end
    on_intel do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.5.4/ender-linux-x64"
      sha256 "31d41b4b34f18ed2baa105dd8b0801df781c8575f4cb82882d01a88c7bbdaa0c"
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
