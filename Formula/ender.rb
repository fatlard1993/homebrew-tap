class Ender < Formula
  desc "Minecraft instances, mods and servers from the command line"
  homepage "https://github.com/fatlard1993/ender-launcher"
  version "0.5.6"
  license "MIT"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.5.6/ender-darwin-arm64"
      sha256 "54cbdd8bc9860844804589401d2791c547f75f1109b6cd33fe444c7f7efc9b8e"
    end
    on_intel do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.5.6/ender-darwin-x64"
      sha256 "0bd8033afc6a101339544e259aeaf19784124a103a698d56d8ab1a3a1b861629"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.5.6/ender-linux-arm64"
      sha256 "fa6ad20074c1fd7a653b406431c8509fa029c8a4e0efca165c8ed170a2481530"
    end
    on_intel do
      url "https://github.com/fatlard1993/ender-launcher/releases/download/v0.5.6/ender-linux-x64"
      sha256 "a684ba366615af51df035a30b5ccb4ef8d43a662aa51096d2e1bab95b8856118"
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
