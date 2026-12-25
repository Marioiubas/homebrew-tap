class Computemesh < Formula
  desc "Turn the computers you own into one compute cluster"
  homepage "https://github.com/Marioiubas/computemesh"
  version "1.5.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/Marioiubas/computemesh/releases/download/v1.5.0/cmesh-v1.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "366ae9548d051699ce561ee1241e4f1637b1dd1b2d47d1878d52e63b7dad46dc"
    end
    on_intel do
      url "https://github.com/Marioiubas/computemesh/releases/download/v1.5.0/cmesh-v1.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "26b0a19605404a21356d56cfae8fbfcc39379e39662ac86e401fd290f8fc0568"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Marioiubas/computemesh/releases/download/v1.5.0/cmesh-v1.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5f61d68109822d8d3ad6aee57e44301d16753a68841571ec24efe5a2be05299e"
    end
    on_intel do
      url "https://github.com/Marioiubas/computemesh/releases/download/v1.5.0/cmesh-v1.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "764d76b4855208c7058f356054d0e3a643dcdc34477e9554d7e2544d2fd0121e"
    end
  end

  def install
    bin.install "cmesh"
  end

  test do
    assert_match "cmesh #{version}", shell_output("#{bin}/cmesh --version")
  end
end
