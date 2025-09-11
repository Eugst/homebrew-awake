class Awake < Formula
  desc "Keep laptop or PC awake by moving cursor to prevent sleep mode"
  homepage "https://github.com/Eugst/awake"
  url "https://github.com/Eugst/awake/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "dab818868ccc116cadce8a6b3b4d290e6cc1685a476363716d6ae9e7a432beff"
  license "MIT"

  depends_on "python@3.11"

  def install
    # Install Python dependencies from requirements.txt
    system "pip3", "install", "-r", "requirements.txt", "--target", libexec/"vendor"

    # Install the main script
    libexec.install "awake.py"

    # Create executable wrapper
    (bin/"awake").write <<~EOS
        #!/bin/bash
        export PYTHONPATH="#{libexec}/vendor:$PYTHONPATH"
        exec "#{Formula["python@3.11"].opt_bin}/python3" "#{libexec}/awake.py" "$@"
    EOS
  end

  test do
    # Test that the script shows usage info when called without proper args
    system "timeout", "2s", "#{bin}/awake", "1"
  end
end
