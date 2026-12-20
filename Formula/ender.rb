class Ender < Formula
  desc "Minecraft instances, mods and servers from the command line"
  homepage "https://github.com/fatlard1993/ender-launcher"
  version "0.5.1"
  license "MIT"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.5.1/ender-darwin-arm64"
      sha256 "dedd8c245238c11f0fb207b9be5a3fd77a8bbb2d4db8140faecbb04b78a74c97"
    end
    on_intel do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.5.1/ender-darwin-x64"
      sha256 "c7bda71c379b00acd8b9c76cd2478dd3f3b218bc4913aa11bfb44e7839893ca5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.5.1/ender-linux-arm64"
      sha256 "00b2eb11dd8f550fa65ac6327ed762b1339a0461b129f98b33fab07f6282b1ff"
    end
    on_intel do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.5.1/ender-linux-x64"
      sha256 "2c97121059cfde3e3d4235fc4a8480679870061babc5680c432152ad9efc33d3"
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
