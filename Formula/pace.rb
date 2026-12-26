class Pace < Formula
  desc "Runs Pace SI tickets on your machine with your own coding agents"
  homepage "https://trypace.si"
  version "0.1.2"

  on_macos do
    on_arm do
      url "https://github.com/tonywritescode/pace-releases/releases/download/pace-v#{version}/pace_#{version}_darwin_arm64.tar.gz"
      sha256 "972184ccdfdbb92afdfa4cd6eef854eaefbe7b78cf4cb53eadd819c69dd6ea1d"
    end
    on_intel do
      url "https://github.com/tonywritescode/pace-releases/releases/download/pace-v#{version}/pace_#{version}_darwin_amd64.tar.gz"
      sha256 "80ff0f0108eeba77f66df36563840a12c38e29319e1e75b995f494d443947f5e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tonywritescode/pace-releases/releases/download/pace-v#{version}/pace_#{version}_linux_arm64.tar.gz"
      sha256 "3c970d72e9ed2fdb4e6e5ce84f3184818e005eff444ac571040d34f1ef83d70f"
    end
    on_intel do
      url "https://github.com/tonywritescode/pace-releases/releases/download/pace-v#{version}/pace_#{version}_linux_amd64.tar.gz"
      sha256 "ee09100158195d84363b1568481abd538bda49b994947d22b0f625b87c4032dc"
    end
  end

  def install
    bin.install "pace"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pace version")
  end
end
