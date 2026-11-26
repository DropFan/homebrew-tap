class Codelens < Formula
  desc "Code stats, health scores, hotspots, coupling, diffs, and cost estimation"
  homepage "https://github.com/DropFan/codelens"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/DropFan/codelens/releases/download/v0.4.0-rust/codelens-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "d977f6dabaff1a399f79f0ac0d753a92c4f176c32e9bbfe35234b24c44861f39"
    end
    on_arm do
      url "https://github.com/DropFan/codelens/releases/download/v0.4.0-rust/codelens-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "157c70618ccf2b3236120c68ed6f28af3fbbded154ab29bf664c21085ced14ec"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/DropFan/codelens/releases/download/v0.4.0-rust/codelens-0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e9db92ecd029348f46c19db5920a832277094872c54ca67a1b5ebb0a4afde23f"
    end
    on_arm do
      url "https://github.com/DropFan/codelens/releases/download/v0.4.0-rust/codelens-0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9f80c52e6882114a161d51e492c89d3fe7cf729d9945f53cebeb62ab31979244"
    end
  end

  def install
    bin.install "codelens"
  end

  test do
    assert_match "codelens", shell_output("#{bin}/codelens --version")
  end
end
