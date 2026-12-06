class Space < Formula
  desc "See what takes up your Mac's disk, and clean it safely, from the terminal"
  homepage "https://github.com/romus/space"
  url "https://github.com/romus/space/releases/download/v0.4.1/space-0.4.1-macos-universal.tar.gz"
  sha256 "ba36f379c3c3d34012dddb2f0cee523126b484be52e232a06d5c40b9db069fdd"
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
