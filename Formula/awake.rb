class Awake < Formula
  desc "Keep your Mac awake: no cursor jiggling, no permissions, no dependencies"
  homepage "https://github.com/Eugst/awake"
  url "https://github.com/Eugst/awake/archive/0b0b21ef75705d28568c2687c8e2ffde7a4ecfb7.tar.gz"
  version "1.0.0"
  sha256 "1561975bf9fd62d2fbf04cde83eeab0123c326d028cbfb7c7312c2ff6d0e4332"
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
