class Ender < Formula
  desc "Minecraft instances, mods and servers from the command line"
  homepage "https://github.com/fatlard1993/ender-launcher"
  version "0.5.7"
  license "MIT"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.5.7/ender-darwin-arm64"
      sha256 "0199ef868318f705f0dfeb8fff6293ab85787881281c8ec4f201845d3df6e990"
    end
    on_intel do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.5.7/ender-darwin-x64"
      sha256 "34e3aa831d1197d984685d8d861f46c77415213475c07a1461529fdde593117f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.5.7/ender-linux-arm64"
      sha256 "9e7fcf32c811afd0d0a018f90f5a63238504357f6c2b87a7864d0f5957012555"
    end
    on_intel do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.5.7/ender-linux-x64"
      sha256 "6d26bea6019caa9325a6220cbe8278e9a1e7fa94a0e92867a448b5d77f8cb8e8"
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
