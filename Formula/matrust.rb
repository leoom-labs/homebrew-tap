# MatRust: MATLAB-compatible numerical engine with a native desktop workspace.
# Prebuilt release archives from https://github.com/leoom-labs/matrust/releases.
class Matrust < Formula
  desc "Numerical workspace that runs a subset of the MATLAB language"
  homepage "https://matrust.dev"
  version "0.1.4"
  license "GPL-3.0-or-later"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/leoom-labs/matrust/releases/download/v0.1.4/MatRust-0.1.4-macos-arm64.tar.gz"
    sha256 "b2e2cfb20ee74b0a692d724057abfcd63ef71ebf982afba87708fc2e74b9c6b3"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/leoom-labs/matrust/releases/download/v0.1.4/MatRust-0.1.4-linux-x64.tar.gz"
    sha256 "9cc1282ee98c13966e7b462a1302e284796fa6d375b530d184c7b04758f09436"
  end

  def install
    # The three programs find each other side by side.
    bin.install "matrust", "matrust-desktop", "matrust-pdf-worker"
    pkgshare.install "bench", "QUICKSTART.txt"
    doc.install "THIRD-PARTY-LICENSES.txt", "notices"
  end

  test do
    assert_match "MatRust #{version}", shell_output("#{bin}/matrust --help")
    assert_match(/ans =\s+6/, shell_output("#{bin}/matrust --eval 'sum([1 2 3])'"))
  end
end
