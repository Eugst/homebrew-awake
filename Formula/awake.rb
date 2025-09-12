class Awake < Formula
  desc "Keep laptop or PC awake by moving cursor to prevent sleep mode"
  homepage "https://github.com/Eugst/awake"
  url "https://github.com/Eugst/awake/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "dc5bb25064a654c3614705f3c5c31328b0c885d821fe60bfbb95c6af98bf5b31"
  license "MIT"

  depends_on "python3"
  depends_on "flox" => :optional

  def install
    libexec.install "awake.py"

    if build.with?("flox")
      # Flox-based installation
      (libexec/"manifest.toml").write <<~EOS
        version = 1
        [install]
        python3 = {}
        python3Packages.pyautogui = {}
        python3Packages.pyobjc-core = {}
        python3Packages.pyobjc = {}
      EOS

      cd libexec do
        system "flox", "init"
        system "flox", "install"
      end

      (bin/"awake").write <<~EOS
        #!/bin/bash
        cd "#{libexec}"
        exec flox activate -- python3 awake.py "$@"
      EOS
    else
      # Traditional pip installation
      system "pip3", "install", "pyautogui", "pyobjc-core", "pyobjc", "--target", libexec/"vendor"

      (bin/"awake").write <<~EOS
        #!/bin/bash
        export PYTHONPATH="#{libexec}/vendor:$PYTHONPATH"
        exec "#{Formula["python@3.11"].opt_bin}/python3" "#{libexec}/awake.py" "$@"
      EOS
    end
  end

  test do
    # Test that the script shows usage info when called without proper args
    system "timeout", "2s", "#{bin}/awake", "1"
  end
end
