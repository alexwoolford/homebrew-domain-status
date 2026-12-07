class DomainStatus < Formula
  desc "Concurrent URL status checker that captures comprehensive metadata in SQLite"
  homepage "https://github.com/alexwoolford/domain-status"
  version "0.2.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/alexwoolford/domain-status/releases/download/v0.2.3/domain-status-macos-aarch64.tar.gz"
      sha256 "5721a0da3d180a6c9d5dd3e11b20f744b0078a11e0fa7fef380db7b32e3ed510"
    else
      url "https://github.com/alexwoolford/domain-status/releases/download/v0.2.3/domain-status-macos-x86_64.tar.gz"
      sha256 "620e1fac4d554ebf83c1075a610ec47ec862c3bef194dd8e75ebb8e3249f2540"
    end
  end

  on_linux do
    url "https://github.com/alexwoolford/domain-status/releases/download/v0.2.3/domain-status-linux-x86_64.tar.gz"
    sha256 "374dead986ba026311dbf9f2db871b40d8d1478e97aeabb0b7eb3799896a1133"
  end

  def install
    bin.install "domain-status"
    bin.install_symlink "domain-status" => "domain_status"
  end

  test do
    assert_match "domain-status", shell_output("\#{bin}/domain-status --version")
  end
end
