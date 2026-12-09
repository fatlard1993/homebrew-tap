class Ender < Formula
  desc "Minecraft instances, mods and servers from the command line"
  homepage "https://github.com/fatlard1993/ender-launcher"
  version "0.4.7"
  license "MIT"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.4.7/ender-darwin-arm64"
      sha256 "b0df1c80c50e2616b4e4a11715339183398c64b7362260902f6d368165c11b90"
    end
    on_intel do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.4.7/ender-darwin-x64"
      sha256 "1de7d30c8aee2d7598b154aed5e20871a0ac8fd738184f9d512a88edcbd53d88"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.4.7/ender-linux-arm64"
      sha256 "034dc1c0d0b83ef855156b3ce909a0db97e5905387224a812245d490cf3e6295"
    end
    on_intel do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.4.7/ender-linux-x64"
      sha256 "c45d6d206ae0b76013b2b535da148b54fc3ed13178f41a3d4bb251f1da889d10"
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
