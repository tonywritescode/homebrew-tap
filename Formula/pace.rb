class Pace < Formula
  desc "Runs Pace SI tickets on your machine with your own coding agents"
  homepage "https://trypace.si"
  version "0.1.5"

  on_macos do
    on_arm do
      url "https://github.com/tonywritescode/pace-releases/releases/download/pace-v#{version}/pace_#{version}_darwin_arm64.tar.gz"
      sha256 "8a1be66483dcf277fc87d0262fe63c1e6d889bdf426ba05e6ff70dbaa5516318"
    end
    on_intel do
      url "https://github.com/tonywritescode/pace-releases/releases/download/pace-v#{version}/pace_#{version}_darwin_amd64.tar.gz"
      sha256 "3504607702144488927001e188ce4bcff282d01a81a937c3c60a2dbe80920314"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tonywritescode/pace-releases/releases/download/pace-v#{version}/pace_#{version}_linux_arm64.tar.gz"
      sha256 "ac045013b9897b841c5b3d0d592159d3b196d1cf3ff9cb4fe0ad3d04e12cd893"
    end
    on_intel do
      url "https://github.com/tonywritescode/pace-releases/releases/download/pace-v#{version}/pace_#{version}_linux_amd64.tar.gz"
      sha256 "466048abc435dfd14ba4f7d5c72a36b62440ea9afdebf33de2f9e440a75c615c"
    end
  end

  def install
    bin.install "pace"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pace version")
  end
end
