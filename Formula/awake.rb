class Awake < Formula
  desc "Keep your Mac awake: no cursor jiggling, no permissions, no dependencies"
  homepage "https://github.com/Eugst/awake"
  url "https://github.com/Eugst/awake/archive/refs/tags/awake-v1.0.0.tar.gz"
  sha256 "f61bcae0ec42dc4269dbcfcb3198cbd3ffa4b25654be98c11f90caac3e5196f7"
  license "MIT"
  head "https://github.com/Eugst/awake.git", branch: "main"

  def install
    bin.install "awake"
  end

  test do
    assert_match "awake", shell_output("#{bin}/awake --version")
    system bin/"awake", "-q", "1s"
  end
end
