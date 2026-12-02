class Space < Formula
  desc "See what takes up your Mac's disk, and clean it safely, from the terminal"
  homepage "https://github.com/romus/space"
  url "https://github.com/romus/space/releases/download/v0.3.1/space-0.3.1-macos-universal.tar.gz"
  sha256 "e5b82d16a3b2feeb490e4a38e83fa44685025e21b4f50ffb9ab08a0851050f86"
  license "MIT"

  depends_on :macos

  def install
    bin.install "space"
    generate_completions_from_executable(bin/"space", "completion")
  end

  test do
    assert_match "space #{version}", shell_output("#{bin}/space version")
  end
end
