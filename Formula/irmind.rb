class Irmind < Formula
  desc "Terminal assistant for incident response and forensic analysis"
  homepage "https://github.com/ns2switch/irmind"
  license any_of: ["MIT", "Apache-2.0"]

  # IRMind release: v0.7.5

  on_macos do
    on_arm do
      url "https://github.com/ns2switch/irmind/releases/download/v0.7.5/irmind-macos-aarch64", using: :nounzip
      sha256 "54c71f612a35eb4c4c398c30061014a33e04b219bef4caead7e33105e0eaa2fd"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.7.5/irmind-evtx-macos-aarch64", using: :nounzip
        sha256 "69efc52c5ee08bec6c214c465bd006adc91c764a47b60a92c38342f803504d3b"
      end
    end
    on_intel do
      url "https://github.com/ns2switch/irmind/releases/download/v0.7.5/irmind-macos-x86_64", using: :nounzip
      sha256 "49e46b68d2c1e381297fb0256dd6bd84e149047bdb93f135288a1301694d9403"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.7.5/irmind-evtx-macos-x86_64", using: :nounzip
        sha256 "f634e5464d63849f2f0d071c4c55f4bbc0143885e5894a4a0f7d8e0b976ebb6a"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ns2switch/irmind/releases/download/v0.7.5/irmind-linux-aarch64", using: :nounzip
      sha256 "42bb15d469dbd6fda1052ef5adeae6b70c505775af94ab0d6c9347aaaa2b02d7"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.7.5/irmind-evtx-linux-aarch64", using: :nounzip
        sha256 "c7bf3e7599c8bf131368f4324bb2f27cc4742662c7d289bcf10013b47cb308fa"
      end
    end
    on_intel do
      url "https://github.com/ns2switch/irmind/releases/download/v0.7.5/irmind-linux-x86_64", using: :nounzip
      sha256 "5d46484f3d619c9df786f2c984283fc3b7468363d436dd1357aedf21da15e307"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.7.5/irmind-evtx-linux-x86_64", using: :nounzip
        sha256 "0e329cfe96e866099636c68d5789c8217a6faefb1f8d17064ab9f7db6091aacf"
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
