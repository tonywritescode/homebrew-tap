class Pace < Formula
  desc "Runs Pace SI tickets on your machine with your own coding agents"
  homepage "https://trypace.si"
  version "0.1.3"

  on_macos do
    on_arm do
      url "https://github.com/tonywritescode/pace-releases/releases/download/pace-v#{version}/pace_#{version}_darwin_arm64.tar.gz"
      sha256 "6560a94a8ac8cdcfda4d04740bafa7059e31519a604458fba0038254088ebf01"
    end
    on_intel do
      url "https://github.com/tonywritescode/pace-releases/releases/download/pace-v#{version}/pace_#{version}_darwin_amd64.tar.gz"
      sha256 "9b33bbfbcb6b8aa04458a3fe978f0a59edb0df4a373c7b4167f947947a4801bd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tonywritescode/pace-releases/releases/download/pace-v#{version}/pace_#{version}_linux_arm64.tar.gz"
      sha256 "064d7b35ad7fc620712637f9eab6d4bea47fd3e7aa9ab2ddb632ecfdbe599c3b"
    end
    on_intel do
      url "https://github.com/tonywritescode/pace-releases/releases/download/pace-v#{version}/pace_#{version}_linux_amd64.tar.gz"
      sha256 "c18547ca374fd11f183085717aeda41e2ec5b2c7b60e52b0c41fa83b87b3098b"
    end
  end

  def install
    bin.install "pace"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pace version")
  end
end
