class Codelens < Formula
  desc "Code stats, health scores, hotspots, coupling, diffs, and cost estimation"
  homepage "https://github.com/DropFan/codelens"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/DropFan/codelens/releases/download/v0.3.1-rust/codelens-0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "9fc5a5a8343f4968973cbfbd5dd3d9b7ce4f0686b33341f0422a4ce62b09da57"
    end
    on_arm do
      url "https://github.com/DropFan/codelens/releases/download/v0.3.1-rust/codelens-0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "d73f561acba2decdbab1bf28e7820d8d8b505808b2c93ce79316420262c0754c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/DropFan/codelens/releases/download/v0.3.1-rust/codelens-0.3.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "39858ed192f8a0dc271aa38a9301c871caef24ef3acd6f7c336df4416c937d19"
    end
    on_arm do
      url "https://github.com/DropFan/codelens/releases/download/v0.3.1-rust/codelens-0.3.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f69dd32499d2f397851ac3a61e16e3217071ee14c39a6f14f527cec13d1bf9e1"
    end
  end

  def install
    bin.install "codelens"
  end

  test do
    assert_match "codelens", shell_output("#{bin}/codelens --version")
  end
end
