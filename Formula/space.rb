class Space < Formula
  desc "See what takes up your Mac's disk, and clean it safely, from the terminal"
  homepage "https://github.com/romus/space"
  url "https://github.com/romus/space/releases/download/v0.4.0/space-0.4.0-macos-universal.tar.gz"
  sha256 "7097c4f2a7ad57a49ff5499c81fc5df3b03521ab16b3254132b053ccee44b1c7"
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
