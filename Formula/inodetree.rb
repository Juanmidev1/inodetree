class Inodetree < Formula
  desc "Fast disk space analyzer with an interactive treemap"
  homepage "https://github.com/Juanmidev1/inodetree"
  url "https://github.com/Juanmidev1/inodetree/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "06601f093e0c299938f41d591d691b8e247119fffcc766c6c07c719221ff9044"
  license "MIT"
  head "https://github.com/Juanmidev1/inodetree.git", branch: "main"

  depends_on "rust" => :build
  depends_on :macos

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    (testpath/"scan/sub").mkpath
    (testpath/"scan/sub/payload.bin").write("x" * 100_000)

    output = shell_output("#{bin}/inodetree --headless #{testpath}/scan")
    assert_match "Largest folders:", output
    assert_match "payload.bin", output
  end
end
