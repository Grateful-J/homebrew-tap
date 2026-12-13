class Deadhead < Formula
  desc "Read webpages in the terminal with curl and headless Chrome"
  homepage "https://github.com/Grateful-J/deadhead"
  url "https://github.com/Grateful-J/deadhead/releases/download/v0.3.0/deadhead-0.3.0.tar.gz"
  version "0.3.0"
  sha256 "b38ae1cee8ced12961392fe1a5b835f5c77936c95c240a1938c75c3bd38475bf"
  license "MIT"

  depends_on "python@3.14"
  uses_from_macos "curl"

  def install
    python = Formula["python@3.14"].opt_bin/"python3.14"
    inreplace "curlpp.py", "#!/usr/bin/env python3", "#!#{python}"
    bin.install "curlpp.py" => "deadhead"
    bin.install_symlink "deadhead" => "curl++"
    %w[deadhead curl++].each do |command|
      (bash_completion/command).write Utils.safe_popen_read(bin/command, "--completion", "bash")
      (zsh_completion/"_#{command}").write Utils.safe_popen_read(bin/command, "--completion", "zsh")
    end
  end

  test do
    %w[deadhead curl++].each do |command|
      assert_equal "#{command} #{version}", shell_output("#{bin}/#{command} --version").strip
      assert_match "--search QUERY", shell_output("#{bin}/#{command} --help")
      assert_equal "Hello", pipe_output("#{bin}/#{command} -", "<p>Hello</p>", 0).strip
    end
  end
end
