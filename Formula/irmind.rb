class Irmind < Formula
  desc "Terminal assistant for incident response and forensic analysis"
  homepage "https://github.com/ns2switch/irmind"
  license any_of: ["MIT", "Apache-2.0"]

  # IRMind release: v0.8.3

  on_macos do
    on_arm do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.3/irmind-macos-aarch64", using: :nounzip
      sha256 "4d1dbf1fe450c8c752937f18f04dda5e93dc30a124d084590c192ea7e80b5aaf"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.3/irmind-evtx-macos-aarch64", using: :nounzip
        sha256 "7e7ff923c7acdc810d826400d8144777a2bb7433ca567566a945d790bea695c8"
      end
    end
    on_intel do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.3/irmind-macos-x86_64", using: :nounzip
      sha256 "1aa47ae7226e7066300baea7e9c65f2118a96f56d255365215146b78b8b5dc26"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.3/irmind-evtx-macos-x86_64", using: :nounzip
        sha256 "ec8684bf45ee6fa77149b7455b2f0f00240abe12715d2adfd530ae6d53a44d66"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.3/irmind-linux-aarch64", using: :nounzip
      sha256 "bf31f870afe0395472505bd2caf478a9f971ec1d214ca49bcc38aed1f8e9a3d9"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.3/irmind-evtx-linux-aarch64", using: :nounzip
        sha256 "91e4a87afbbf5fffe132c7ca478a062d17a2d120865d8213c432a766e0808086"
      end
    end
    on_intel do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.3/irmind-linux-x86_64", using: :nounzip
      sha256 "4e7175ec05f19c3b4b4f026da4310238e4f827af037221a31b1d519f3ca92060"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.3/irmind-evtx-linux-x86_64", using: :nounzip
        sha256 "44257f5bb61680b4880260b5889cbe9b144fa6d25214b83728beb9cbc0140e38"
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
