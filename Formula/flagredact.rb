class Flagredact < Formula
  desc "Reversible retrospective CTF flag redaction for terminal scrollback"
  homepage "https://github.com/Daxxtropezz/flagredact"
  url "https://github.com/Daxxtropezz/flagredact/releases/download/1.0.0-rc.2/flagredact-1.0.0rc2.tar.gz"
  version "1.0.0rc2"
  sha256 "34a42d6b217ca4ca449c6c1d4e114ea1dce5ab8fbb40048a8469a74255f60939"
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
    assert_equal "flagredact #{version}", shell_output("#{bin}/flagredact --version").strip
    assert_match "Backend:", shell_output("#{bin}/flagredact status")
  end
end
