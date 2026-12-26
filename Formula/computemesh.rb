class Computemesh < Formula
  desc "Turn the computers you own into one compute cluster"
  homepage "https://github.com/Marioiubas/computemesh"
  version "1.6.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/Marioiubas/computemesh/releases/download/v1.6.0/cmesh-v1.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "4e94927bf6a6f44730e658b1c047851083552f48197870d441d4e46a411abb0e"
    end
    on_intel do
      url "https://github.com/Marioiubas/computemesh/releases/download/v1.6.0/cmesh-v1.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "9b0de8b26ef1f8ad3377c59d72323737e1c36ebdad714f300a06859961eff13e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Marioiubas/computemesh/releases/download/v1.6.0/cmesh-v1.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1c2e418146348101f6c263c34c26ad4ec219f1c75a7a88c65828ba030c4da34c"
    end
    on_intel do
      url "https://github.com/Marioiubas/computemesh/releases/download/v1.6.0/cmesh-v1.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9b35b4f6233a1df19ca0d2af830e7a869baece60b3e8dc86e6ccc13c0d7ba1f4"
    end
  end

  def install
    bin.install "cmesh"
  end

  test do
    assert_match "cmesh #{version}", shell_output("#{bin}/cmesh --version")
  end
end
