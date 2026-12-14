class Irmind < Formula
  desc "Terminal assistant for incident response and forensic analysis"
  homepage "https://github.com/ns2switch/irmind"
  license any_of: ["MIT", "Apache-2.0"]

  # IRMind release: v0.8.10

  on_macos do
    on_arm do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.10/irmind-macos-aarch64", using: :nounzip
      sha256 "a0d531d2ecb704a6199860c864729ddd93ce54dd7af107fc30af24edeb175a2d"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.10/irmind-evtx-macos-aarch64", using: :nounzip
        sha256 "726eb9657bae24a9e21768606475efdffebc4feb0c9b05cf179015f5e8747d36"
      end
    end
    on_intel do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.10/irmind-macos-x86_64", using: :nounzip
      sha256 "42fe273b9e32643888b4356983887c31d1604c3eb932c8f3abe003b2409b9b3d"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.10/irmind-evtx-macos-x86_64", using: :nounzip
        sha256 "2386b8029c62c336f0c17bc3cff3be4d4f85216903eba75f93f2ed017990e9f4"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.10/irmind-linux-aarch64", using: :nounzip
      sha256 "4836846016f09ae4a0b8c3b85d7aed58f2c05a92efbcad970de2da7a6b8e22fd"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.10/irmind-evtx-linux-aarch64", using: :nounzip
        sha256 "b5926d9a252504954d6138bdf126722bec791090ef7558ddfa9f2fea16175824"
      end
    end
    on_intel do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.10/irmind-linux-x86_64", using: :nounzip
      sha256 "1f5d3f08034ed995282b75f20912e95123106c8c8dc7468a83279877124132f4"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.10/irmind-evtx-linux-x86_64", using: :nounzip
        sha256 "f092bf35e2afd1090b01293b8a69f3a48b106e9057682a2c66fc2d75ec767d71"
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
