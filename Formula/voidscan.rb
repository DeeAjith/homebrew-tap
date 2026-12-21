class Voidscan < Formula
  desc "Futuristic macOS storage scanner for the terminal"
  homepage "https://github.com/DeeAjith/voidscan"
  url "https://github.com/DeeAjith/voidscan/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "079513794484397b3261740ffc5d38a1661b9d69b9ca32967fb8a4c967cab08d"
  license "MIT"

  depends_on :macos

  def install
    # Standalone: the stdlib-only Python script, run by the python3 that ships with macOS. No Node, no npm.
    inreplace "voidscan.py", "#!/usr/bin/env python3", "#!/usr/bin/python3"
    bin.install "voidscan.py" => "voidscan"
  end

  test do
    assert_match "selftest ok", shell_output("#{bin}/voidscan --test")
  end
end
