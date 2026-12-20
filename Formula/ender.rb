class Ender < Formula
  desc "Minecraft instances, mods and servers from the command line"
  homepage "https://github.com/fatlard1993/ender-launcher"
  version "0.5.2"
  license "MIT"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.5.2/ender-darwin-arm64"
      sha256 "6b492b39efec6b2f568c520e37a8ad2c72476a67add4031a8c2d3caeb807d90f"
    end
    on_intel do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.5.2/ender-darwin-x64"
      sha256 "c25f8161f07b00ed71d2d5a2fd7c96fd50a5b576ad81d105373e61d0d6c719dc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.5.2/ender-linux-arm64"
      sha256 "f1e7b9748b403b515362165fbd2918360a22ff156e10a7bd4a870c6753481b7a"
    end
    on_intel do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.5.2/ender-linux-x64"
      sha256 "a0319f4ce96a827eafcf584c2712b2170f596b93415e272828c624dbc5bf863f"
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
