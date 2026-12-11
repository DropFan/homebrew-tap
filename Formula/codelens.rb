class Codelens < Formula
  desc "Code stats, health scores, hotspots, coupling, diffs, and cost estimation"
  homepage "https://github.com/DropFan/codelens"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/DropFan/codelens/releases/download/v0.4.1-rust/codelens-0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "2786de69d932bf5b8cebf66028fc0e1a4a58781982e40f79305296c8e1fd2a7b"
    end
    on_arm do
      url "https://github.com/DropFan/codelens/releases/download/v0.4.1-rust/codelens-0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "b1f4ca3c737f8bdec08bbb24f9563d70a22b4984074cd8a40284b79cfabcbea3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/DropFan/codelens/releases/download/v0.4.1-rust/codelens-0.4.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a233e7466dcc8c613a609e3c84eb6a34bd234fa1c3dde859fefc59fe2b7fa8ad"
    end
    on_arm do
      url "https://github.com/DropFan/codelens/releases/download/v0.4.1-rust/codelens-0.4.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "99d243e017502771190bd099225cc4c44435cf91f53bc5b42e5c486871d08beb"
    end
  end

  def install
    bin.install "codelens"
  end

  test do
    assert_match "codelens", shell_output("#{bin}/codelens --version")
  end
end
