class Irmind < Formula
  desc "Terminal assistant for incident response and forensic analysis"
  homepage "https://github.com/ns2switch/irmind"
  license any_of: ["MIT", "Apache-2.0"]

  # IRMind release: v0.8.11

  on_macos do
    on_arm do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.11/irmind-macos-aarch64", using: :nounzip
      sha256 "adce3cddf3d2f09a758f5feed265e95b2342a365434fccbe36f63620c97c170e"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.11/irmind-evtx-macos-aarch64", using: :nounzip
        sha256 "be8f6d40095a4aeb40e7d1853581839ed56a310161abb2c27b00dcc3c84e9340"
      end
    end
    on_intel do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.11/irmind-macos-x86_64", using: :nounzip
      sha256 "a10498897299a775b48065ad9d0f8cd38a29b219d6b53c7a85ce4c4330133c6c"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.11/irmind-evtx-macos-x86_64", using: :nounzip
        sha256 "87656692abab884fbd8da11b7b7c28802d19b555c0a7a70a99260732cc91b634"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.11/irmind-linux-aarch64", using: :nounzip
      sha256 "159141df72ce3e3cfa3d0d11c6713b04804a279b6ed09747a161f9e97be85b43"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.11/irmind-evtx-linux-aarch64", using: :nounzip
        sha256 "5750abbb9efc2eb87ef9aff5ae2dda9ca0b6b54a9d0f67a1304b539a32545929"
      end
    end
    on_intel do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.11/irmind-linux-x86_64", using: :nounzip
      sha256 "c7c7cfec9c3f73b2d096af44eb92254fa7ee608d0bc3d40df4a497500b9ced94"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.11/irmind-evtx-linux-x86_64", using: :nounzip
        sha256 "80457c553c65a07f71d1b52169ef7bf58e6a0bdcf74670557a1a1f8d4e9eab6c"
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
