class CurlPlusPlus < Formula
  desc "Read webpages in the terminal with curl and headless Chrome"
  homepage "https://github.com/Grateful-J/curl-plus-plus"
  url "https://github.com/Grateful-J/curl-plus-plus/releases/download/v0.1.0/curl_plus_plus-0.1.0.tar.gz"
  version "0.1.0"
  sha256 "dd14727942674e52932529aa3c67d4a2eec983f85dffb729688fbccca379489b"
  license "MIT"

  depends_on "python@3.14"
  uses_from_macos "curl"

  def install
    python = Formula["python@3.14"].opt_bin/"python3.14"
    inreplace "curlpp.py", "#!/usr/bin/env python3", "#!#{python}"
    bin.install "curlpp.py" => "curl++"
    (bash_completion/"curl++").write Utils.safe_popen_read(bin/"curl++", "--completion", "bash")
    (zsh_completion/"_curl++").write Utils.safe_popen_read(bin/"curl++", "--completion", "zsh")
  end

  test do
    assert_equal "curl++ #{version}", shell_output("#{bin}/curl++ --version").strip
    assert_equal "Hello", pipe_output("#{bin}/curl++ -", "<p>Hello</p>", 0).strip
  end
end
