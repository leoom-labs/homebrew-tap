# MatRust: MATLAB-compatible numerical engine with a native desktop workspace.
# Prebuilt release archives from https://github.com/leoom-labs/matrust/releases.
class Matrust < Formula
  desc "Numerical workspace that runs a subset of the MATLAB language"
  homepage "https://matrust.dev"
  version "0.1.5"
  license "GPL-3.0-or-later"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/leoom-labs/matrust/releases/download/v0.1.5/MatRust-0.1.5-macos-arm64.tar.gz"
    sha256 "115885c2ebb8ee4f78e3b0aaa11b8b0b31fd57a7c023403bc8f25a9613f01a22"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/leoom-labs/matrust/releases/download/v0.1.5/MatRust-0.1.5-linux-x64.tar.gz"
    sha256 "2573bff9f3452b0fa3e6d3dfa555e9946d790a901f79cdad6b97232e50601710"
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
