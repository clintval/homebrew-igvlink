class Igvlink < Formula
  desc "Magically open igv:// links in IGV, starting IGV when it is not running"
  homepage "https://github.com/clintval/igvlink"
  url "https://github.com/clintval/igvlink/archive/refs/tags/0.1.1.tar.gz"
  sha256 "91efd48136698f84c6598e7dbfab02bc1b64e9d242d1d516bede78038c7156a4"
  license "MIT"
  head "https://github.com/clintval/igvlink.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  def caveats
    <<~EOS
      igvlink needs IGV desktop 2.17 or newer:
        brew install --cask igv

      Register igvlink once so igv:// links open IGV:
        igvlink register
    EOS
  end

  test do
    ENV["IGVLINK_PORT"] = "60151"
    assert_equal "http://127.0.0.1:60151/goto?locus=TP53\n",
                 shell_output("#{bin}/igvlink open --dry-run 'igv://goto?locus=TP53'")
    assert_match "Refusing to run",
                 shell_output("#{bin}/igvlink open --dry-run 'igv://execute?command=exit' 2>&1", 1)
  end
end
