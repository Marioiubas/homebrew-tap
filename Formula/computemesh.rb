class Computemesh < Formula
  desc "Turn the computers you own into one compute cluster"
  homepage "https://github.com/Marioiubas/computemesh"
  version "1.4.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/Marioiubas/computemesh/releases/download/v1.4.1/cmesh-v1.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "499b722647383469b56aaf7192b1f8e3de5218f61ba9cd5fa8dcda59d3082cfe"
    end
    on_intel do
      url "https://github.com/Marioiubas/computemesh/releases/download/v1.4.1/cmesh-v1.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "6a32b1c2b92f2da90f44851bb7f04539adb88f6e6f7c48d320bb915e22a2221a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Marioiubas/computemesh/releases/download/v1.4.1/cmesh-v1.4.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "99479406f12d67bb0f69e9b3a4274848eac13d49fd4032018d72f6a2ad3e6b5b"
    end
    on_intel do
      url "https://github.com/Marioiubas/computemesh/releases/download/v1.4.1/cmesh-v1.4.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c02cd25c4c09ecdc9af44154c6f237754924cfa8aead1af675cc1e23f4bfeebe"
    end
  end

  def install
    bin.install "cmesh"
  end

  test do
    assert_match "cmesh #{version}", shell_output("#{bin}/cmesh --version")
  end
end
