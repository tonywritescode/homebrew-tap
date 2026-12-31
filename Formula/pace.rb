class Pace < Formula
  desc "Runs Pace SI tickets on your machine with your own coding agents"
  homepage "https://trypace.si"
  version "0.1.4"

  on_macos do
    on_arm do
      url "https://github.com/tonywritescode/pace-releases/releases/download/pace-v#{version}/pace_#{version}_darwin_arm64.tar.gz"
      sha256 "1beffc6b77fee871ca1b787f55198234e353472d24ca6ab9df1ddea5bb276ab4"
    end
    on_intel do
      url "https://github.com/tonywritescode/pace-releases/releases/download/pace-v#{version}/pace_#{version}_darwin_amd64.tar.gz"
      sha256 "a3830b5af8cd59c0d5551b783c04ca1dded5cd99c99c431c29b071b1725e6266"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tonywritescode/pace-releases/releases/download/pace-v#{version}/pace_#{version}_linux_arm64.tar.gz"
      sha256 "8d4eeb6791a35af3c26d8915cb38872f2f5a6f762987fe1c9bfb24230262afca"
    end
    on_intel do
      url "https://github.com/tonywritescode/pace-releases/releases/download/pace-v#{version}/pace_#{version}_linux_amd64.tar.gz"
      sha256 "ce95cf32fbff0bef161672a19ac0254c0aee5a40c88c1d79c33aa053cd5aec9b"
    end
  end

  def install
    bin.install "pace"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pace version")
  end
end
