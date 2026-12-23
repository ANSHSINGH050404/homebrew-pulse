class Pulse < Formula
  desc "Linux system monitor written in Blood"
  homepage "https://github.com/ANSHSINGH050404/Pulse"
  url "https://github.com/ANSHSINGH050404/Pulse/releases/download/v0.1.0/pulse-v0.1.0-linux-x86_64.tar.gz"
  sha256 "2f0628d53558269f8cb4fb91812d825fd5fcaf93c8929b5f313a6c68560d2fa5"
  license "MIT"
  version "0.1.0"

  depends_on :linux
  depends_on arch: :x86_64

  def install
    bin.install "pulse"
    doc.install "README.md", "LICENSE"
  end

  test do
    assert_equal "Pulse #{version}", shell_output("#{bin}/pulse --version").strip
    assert_match "Usage: pulse", shell_output("#{bin}/pulse --help")
  end
end
