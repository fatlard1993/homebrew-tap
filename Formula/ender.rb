class Ender < Formula
  desc "Minecraft instances, mods and servers from the command line"
  homepage "https://github.com/fatlard1993/ender-launcher"
  version "0.5.3"
  license "MIT"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.5.3/ender-darwin-arm64"
      sha256 "7675ab47ac5fac568598abaf71477d48dbe5075e300d0560acdd6d4611dc197e"
    end
    on_intel do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.5.3/ender-darwin-x64"
      sha256 "13bc19239a257dc56909a2060c116efa202725fad751c15f9513c6489b160391"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.5.3/ender-linux-arm64"
      sha256 "7133f98453b5d75ecd62053d10818e0fbcf890aaa0314ed496ed04358c60ea87"
    end
    on_intel do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.5.3/ender-linux-x64"
      sha256 "0fb341d7ac612612c00fb2b6cb80d9bc8884a41b68e105b9bd1ceaa39436d9ff"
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
