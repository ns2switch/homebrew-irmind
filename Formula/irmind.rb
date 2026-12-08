class Irmind < Formula
  desc "Terminal assistant for incident response and forensic analysis"
  homepage "https://github.com/ns2switch/irmind"
  license any_of: ["MIT", "Apache-2.0"]

  # IRMind release: v0.8.2

  on_macos do
    on_arm do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.2/irmind-macos-aarch64", using: :nounzip
      sha256 "02f7621438f4e5c9b2251eecfa49fdafc4e1c5724c90d72699770d80664f85ca"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.2/irmind-evtx-macos-aarch64", using: :nounzip
        sha256 "0cfa1340f8dda1eab690f7138cfa31a50017ede6aa4ba8759bc05ebca8797016"
      end
    end
    on_intel do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.2/irmind-macos-x86_64", using: :nounzip
      sha256 "f9fd4ff2fc745a599636a54c8515b725b06cc19db54e3b1fe2026d6d4894c1e6"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.2/irmind-evtx-macos-x86_64", using: :nounzip
        sha256 "9846d383c7f4aeebd83f69bc6785d371f3e4bfdcd62ccd8c95f007084ca0fa88"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.2/irmind-linux-aarch64", using: :nounzip
      sha256 "9fd37572e3c342ea17c19cd1d495862d6773738a43af88fdd4c31d813ca47cd3"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.2/irmind-evtx-linux-aarch64", using: :nounzip
        sha256 "feac3516de033970df5cae04e9ec08e5877b45000af67f1c38b09c620b9179a7"
      end
    end
    on_intel do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.2/irmind-linux-x86_64", using: :nounzip
      sha256 "e66f1eb212c98d255f7629bb5d1ca1ad43313558bf0284a324528b090388a4c9"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.2/irmind-evtx-linux-x86_64", using: :nounzip
        sha256 "0062c08f99142e7cb1b6c257213dadba2e86582b098f17ba72baf379911d5a3b"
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
