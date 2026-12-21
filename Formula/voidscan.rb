class Voidscan < Formula
  desc "Futuristic macOS storage scanner for the terminal"
  homepage "https://github.com/DeeAjith/voidscan"
  url "https://github.com/DeeAjith/voidscan/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "b7ff24c4d166aaebedebfe5ea2f77606680962bf780c72fc5fbc56a3fef04eea"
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
