class Awake < Formula
  desc "Keep your Mac awake: no cursor jiggling, no permissions, no dependencies"
  homepage "https://github.com/Eugst/awake"
  url "https://github.com/Eugst/awake/archive/refs/tags/awake-v1.0.1.tar.gz"
  sha256 "d26b15cb884fd0750c158b5fb047b132cced1a68bddc721249a34702b06702ef"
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
