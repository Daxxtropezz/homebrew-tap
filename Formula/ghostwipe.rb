class Ghostwipe < Formula
  GHOSTWIPE_VERSION = "2.1.3".freeze

  desc "Cross-platform maintenance and cleanup utility for Linux and macOS"
  homepage "https://github.com/Daxxtropezz/ghostwipe"
  url "https://github.com/Daxxtropezz/ghostwipe/releases/download/v#{GHOSTWIPE_VERSION}/ghostwipe.tar.gz"
  version GHOSTWIPE_VERSION
  sha256 "aa665dd4ee7d82d44360ce4a2619f3c99db5dc9d751f824a511195f38b0feae9"
  license "MIT"

  depends_on "bash"

  def install
    inreplace "ghostwipe", "#!/usr/bin/env bash", "#!#{formula_opt_bin("bash")}/bash"
    bin.install "ghostwipe"
  end

  test do
    output = shell_output("#{bin}/ghostwipe --version")
    assert_equal "Ghostwipe v#{version}", output.strip

    assert_match "Ghostwipe", shell_output("#{bin}/ghostwipe --help")
  end
end
