class Flagredact < Formula
  desc "Reversible retrospective CTF flag redaction for terminal scrollback"
  homepage "https://github.com/Daxxtropezz/flagredact"
  url "https://github.com/Daxxtropezz/flagredact/releases/download/1.0.0-rc.3/flagredact-1.0.0rc3.tar.gz"
  sha256 "11a9078b3531fdf001fe28e53548c8c8de996b06d43051cb2013e75787a9d17c"
  license "CC0-1.0"

  depends_on "python@3.14"
  depends_on "tmux"

  def install
    libexec.install "src/flagredact"
    (bin/"flagredact").write <<~SH
      #!/bin/sh
      export PYTHONPATH="#{libexec}"
      exec "#{formula_opt_bin("python@3.14")}/python3.14" -m flagredact "$@"
    SH
    chmod 0755, bin/"flagredact"
  end

  test do
    assert_equal "flagredact 1.0.0rc3", shell_output("#{bin}/flagredact --version").strip
    assert_match "Backend:", shell_output("#{bin}/flagredact status")
  end
end
