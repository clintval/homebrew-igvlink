class Igvlink < Formula
  desc "Magically open igv:// links in IGV, starting IGV when it is not running"
  homepage "https://github.com/clintval/igvlink"
  url "https://github.com/clintval/igvlink/archive/refs/tags/0.1.0.tar.gz"
  sha256 "d406072a9627ae8361d52bf228f31cc3e9a46f77903efc0d6c48f4554e36d5c8"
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
