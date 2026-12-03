class Ghostwipe < Formula
  GHOSTWIPE_VERSION = "2.1.4".freeze

  desc "Cross-platform maintenance and cleanup utility for Linux and macOS"
  homepage "https://github.com/Daxxtropezz/ghostwipe"
  url "https://github.com/Daxxtropezz/ghostwipe/archive/refs/tags/v#{GHOSTWIPE_VERSION}.tar.gz"
  version GHOSTWIPE_VERSION
  sha256 "bb01c86e2db7955285c4f8a7792a514be225ce6796b950848a3b5a7e5ca3e432"
  license "MIT"

  depends_on "bash"

  def install
    inreplace "ghostwipe", "#!/usr/bin/env bash", "#!#{Formula["bash"].opt_bin}/bash"
    bin.install "ghostwipe"
  end

  test do
    output = shell_output("#{bin}/ghostwipe --version")
    assert_equal "Ghostwipe v#{version}", output.strip

    assert_match "Ghostwipe", shell_output("#{bin}/ghostwipe --help")
  end
end
