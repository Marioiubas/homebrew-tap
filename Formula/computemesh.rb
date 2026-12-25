class Computemesh < Formula
  desc "Turn the computers you own into one compute cluster"
  homepage "https://github.com/Marioiubas/computemesh"
  version "1.5.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/Marioiubas/computemesh/releases/download/v1.5.1/cmesh-v1.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "06fd5be3ed57985ab47098361ea8c94ebabfa576658d9fb56216ec9556993062"
    end
    on_intel do
      url "https://github.com/Marioiubas/computemesh/releases/download/v1.5.1/cmesh-v1.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "bc8fa9aaa46108dc0e1ca02a5482f8365bd75963434a624efd583bbbc826f84e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Marioiubas/computemesh/releases/download/v1.5.1/cmesh-v1.5.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "973fd1a4ea65fe35b3e43a69e46c772dbb87871fc22c46bc87fe83a39789d7d1"
    end
    on_intel do
      url "https://github.com/Marioiubas/computemesh/releases/download/v1.5.1/cmesh-v1.5.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "abbce8a8d8a0d8413e7bc67b52c5717dd1cd9192037d6ef1620e0011a57ebade"
    end
  end

  def install
    bin.install "cmesh"
  end

  test do
    assert_match "cmesh #{version}", shell_output("#{bin}/cmesh --version")
  end
end
