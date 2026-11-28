class Space < Formula
  desc "See what takes up your Mac's disk, and clean it safely, from the terminal"
  homepage "https://github.com/romus/space"
  url "https://github.com/romus/space/releases/download/v0.3.0/space-0.3.0-macos-universal.tar.gz"
  sha256 "d4a9b3c48f659a5c285b11e8ec75519d8c9d6cf88fba26ec82ba1d0e150b67e7"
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
