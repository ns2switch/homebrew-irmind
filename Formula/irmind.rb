class Irmind < Formula
  desc "Terminal assistant for incident response and forensic analysis"
  homepage "https://github.com/ns2switch/irmind"
  license any_of: ["MIT", "Apache-2.0"]

  # IRMind release: v0.8.8

  on_macos do
    on_arm do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.8/irmind-macos-aarch64", using: :nounzip
      sha256 "6fbf2a2ae165aca0b7b0c7b8752a50715b39f356333e6105496e3743513c8378"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.8/irmind-evtx-macos-aarch64", using: :nounzip
        sha256 "161f910ff2ccc36b154c68cc649e744d7f70fe36bbb450a970ec7db3778f5f75"
      end
    end
    on_intel do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.8/irmind-macos-x86_64", using: :nounzip
      sha256 "5e34f372f3be9f1b2c5fab22a53daed766df1bb2adf489bea9173931f47a74de"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.8/irmind-evtx-macos-x86_64", using: :nounzip
        sha256 "6e5ea46c4900fe93186d0f5475d85beff7654f946bfdd8a5e6cffe3ed2156040"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.8/irmind-linux-aarch64", using: :nounzip
      sha256 "7c5e5cd4fc06be91c5016efc3d07a5637624def8aa72df4496880fb28a6e1480"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.8/irmind-evtx-linux-aarch64", using: :nounzip
        sha256 "936393e8cfa14fc22f3bec2b0bbf827971cc2257e170f21706c3c1a4a7ceaf32"
      end
    end
    on_intel do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.8/irmind-linux-x86_64", using: :nounzip
      sha256 "097653b35376b679b074ed08f054a70afba7159ea98f75cc490fa103be3116d6"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.8/irmind-evtx-linux-x86_64", using: :nounzip
        sha256 "7563607fe793a3a92527e286deca9b1e8eb5206cb48b002183e11d9b9a5f60c8"
      end
    end
  end

  def install
    bin.install Dir["irmind-*"].fetch(0) => "irmind"
    resource("irmind-evtx").stage do
      bin.install Dir["irmind-evtx-*"].fetch(0) => "irmind-evtx"
    end
  end

  test do
    assert_equal "irmind #{version}\n", shell_output("#{bin}/irmind --version")
    assert_match "Usage:", shell_output("#{bin}/irmind --help")
    assert_path_exists bin/"irmind-evtx"
  end
end
