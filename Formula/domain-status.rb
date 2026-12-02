class DomainStatus < Formula
  desc "Concurrent URL status checker that captures comprehensive metadata in SQLite"
  homepage "https://github.com/alexwoolford/domain-status"
  version "0.2.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/alexwoolford/domain-status/releases/download/v0.2.2/domain-status-macos-aarch64.tar.gz"
      sha256 "beeff14eeea96cc848b2edc4bb3502ec4b235b982a52e99cbb42a2048bace94a"
    else
      url "https://github.com/alexwoolford/domain-status/releases/download/v0.2.2/domain-status-macos-x86_64.tar.gz"
      sha256 "417dff6ce78b01fbbd661268aded8c65fc24daa6c05eade69835c775d44d26f9"
    end
  end

  on_linux do
    url "https://github.com/alexwoolford/domain-status/releases/download/v0.2.2/domain-status-linux-x86_64.tar.gz"
    sha256 "cef684fe73d5c576b8e1b43387272b80f4ec38e1104d48150d2840a4203ef3b3"
  end

  def install
    bin.install "domain-status"
    bin.install_symlink "domain-status" => "domain_status"
  end

  test do
    assert_match "domain-status", shell_output("\#{bin}/domain-status --version")
  end
end
