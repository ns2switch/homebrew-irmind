class Irmind < Formula
  desc "Terminal assistant for incident response and forensic analysis"
  homepage "https://github.com/ns2switch/irmind"
  license any_of: ["MIT", "Apache-2.0"]

  # IRMind release: v0.8.9

  on_macos do
    on_arm do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.9/irmind-macos-aarch64", using: :nounzip
      sha256 "6e0498993fd8023ebc284028fcdf5592283f97fb75f9fb4260fd4b8f49543179"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.9/irmind-evtx-macos-aarch64", using: :nounzip
        sha256 "6740ee1c7c4cb5da7277373b18b9e0b6b0ab3f7d1610b8992bded3538c737847"
      end
    end
    on_intel do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.9/irmind-macos-x86_64", using: :nounzip
      sha256 "b9595b838cd4abeaecfa45782e55650b323c26fb2a49e03eeb41610e979898e0"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.9/irmind-evtx-macos-x86_64", using: :nounzip
        sha256 "21a7f718f3dbf2cc39423feaabca4f5d86ed7a2863fb91e4d28be0dadecf0a9d"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.9/irmind-linux-aarch64", using: :nounzip
      sha256 "215c7ddcfca51e6f3fa052fdf2c018cc64323ef75bd41a29bf3b4fe3c60e4201"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.9/irmind-evtx-linux-aarch64", using: :nounzip
        sha256 "a08b97ae694057eca905ec50d46414951756ef75f213abd67ead190108ebc079"
      end
    end
    on_intel do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.9/irmind-linux-x86_64", using: :nounzip
      sha256 "d1747124ab934d891a845fc573ebb80b3d1e5c62ea9c69d050fd0f0d5ecefa80"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.9/irmind-evtx-linux-x86_64", using: :nounzip
        sha256 "964f28d7bce801bbc06ef3a57187b5fc594f28d1451b2e014a526c0ab308f348"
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
