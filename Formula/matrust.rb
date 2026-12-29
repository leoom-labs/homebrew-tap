# MatRust: MATLAB-compatible numerical engine with a native desktop workspace.
# Prebuilt release archives from https://github.com/leoom-labs/matrust/releases.
class Matrust < Formula
  desc "Numerical workspace that runs a subset of the MATLAB language"
  homepage "https://matrust.dev"
  version "0.1.6"
  license "GPL-3.0-or-later"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/leoom-labs/matrust/releases/download/v0.1.6/MatRust-0.1.6-macos-arm64.tar.gz"
    sha256 "7ea0621fe127279e87fc37e583ae9a338b1dce842f833fde3c780df39a1b1b9a"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/leoom-labs/matrust/releases/download/v0.1.6/MatRust-0.1.6-linux-x64.tar.gz"
    sha256 "d29b21417060d7e3ff5d92851ea3ed33206e52b13ffbdc0a32c32f30cd26115b"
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
