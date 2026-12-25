class Pace < Formula
  desc "Runs Pace SI tickets on your machine with your own Claude or Gemini"
  homepage "https://trypace.si"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/tonywritescode/pace-releases/releases/download/pace-v#{version}/pace_#{version}_darwin_arm64.tar.gz"
      sha256 "2a975153536576a1d4afda84ffe6f38f4a0d409d9a833765645395e02c59ca91"
    end
    on_intel do
      url "https://github.com/tonywritescode/pace-releases/releases/download/pace-v#{version}/pace_#{version}_darwin_amd64.tar.gz"
      sha256 "d8220665cbd9c183f8547ab1c8ed5a58bdb5c8f766e1918779766332cb17fc5c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tonywritescode/pace-releases/releases/download/pace-v#{version}/pace_#{version}_linux_arm64.tar.gz"
      sha256 "49a196e688cf249f46a37df6f30093d33e9fa7e7967cf6e1e8b1473adcdbd9e3"
    end
    on_intel do
      url "https://github.com/tonywritescode/pace-releases/releases/download/pace-v#{version}/pace_#{version}_linux_amd64.tar.gz"
      sha256 "2b4e2ec1e04304c3fd1a90fe3bd2c723e5be0e24dc66f52929e9875f580f543b"
    end
  end

  def install
    bin.install "pace"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pace version")
  end
end
