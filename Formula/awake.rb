class Awake < Formula
  desc "Keep laptop or PC awake by moving cursor to prevent sleep mode"
  homepage "https://github.com/Eugst/awake"
  url "https://github.com/Eugst/awake/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "dc5bb25064a654c3614705f3c5c31328b0c885d821fe60bfbb95c6af98bf5b31"
  license "MIT"

  depends_on "python3"

  def install
    # Install Python dependencies from requirements.txt
    system "pip3", "install", "-r", "requirements.txt", "--target", libexec/"vendor"

    # Install the main script
    libexec.install "awake.py"

    # Create executable wrapper
    (bin/"awake").write <<~EOS
        #!/bin/bash
        export PYTHONPATH="#{libexec}/vendor:$PYTHONPATH"
        exec python3 "#{libexec}/awake.py" "$@"
    EOS
  end

  test do
    # Test that the script shows usage info when called without proper args
    system "timeout", "2s", "#{bin}/awake", "1"
  end
end
