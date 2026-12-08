class Ztk < Formula
  ZTK_VERSION = "1.2.4".freeze

  desc "DevSecOps bootstrap toolkit for cloud, containers, Kubernetes, and security"
  homepage "https://github.com/Daxxtropezz/ZeroTrustKit"
  url "https://github.com/Daxxtropezz/ZeroTrustKit/archive/refs/tags/v#{ZTK_VERSION}.tar.gz"
  sha256 "c3530cce83406369d72788c2ec5f5646cad4e194e355532f85a2ab96148e025b"
  license "MIT"

  depends_on "bash"

  def install
    inreplace "ztk", "#!/usr/bin/env bash", "#!#{Formula["bash"].opt_bin}/bash"

    bin.install "ztk"
  end

  test do
    output = shell_output("#{bin}/ztk --version")
    assert_equal "ZeroTrustKit v#{version}", output.strip

    output = shell_output("#{bin}/ztk --list")
    assert_match "Base Packages", output
    assert_match "Git - Version Control", output
    assert_match "Azure CLI - Microsoft Azure", output

    assert_match "ZeroTrustKit", shell_output("#{bin}/ztk --help")
  end
end
