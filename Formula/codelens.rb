class Codelens < Formula
  desc "Code stats, health scores, hotspots, coupling, diffs, and cost estimation"
  homepage "https://github.com/DropFan/codelens"
  version "0.4.2"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/DropFan/codelens/releases/download/v0.4.2-rust/codelens-0.4.2-x86_64-apple-darwin.tar.gz"
      sha256 "6f1e0c9077d8e7eab56a6304642b40d0bef4eaa8c8e8289ede8b94606e061819"
    end
    on_arm do
      url "https://github.com/DropFan/codelens/releases/download/v0.4.2-rust/codelens-0.4.2-aarch64-apple-darwin.tar.gz"
      sha256 "38a07857ae9b48a51f2747950e3f09daa14374ebe688cf62959c70e31ffb8abe"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/DropFan/codelens/releases/download/v0.4.2-rust/codelens-0.4.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dca4b7e4eed8e36772a340d27a20a1c851a750ce350fa006a658f2c978d83fee"
    end
    on_arm do
      url "https://github.com/DropFan/codelens/releases/download/v0.4.2-rust/codelens-0.4.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7b167de8c9f01788b57405f5a25656408670fe3cb1602dcb546aec6cb2e53ac9"
    end
  end

  def install
    bin.install "codelens"
  end

  test do
    assert_match "codelens", shell_output("#{bin}/codelens --version")
  end
end
