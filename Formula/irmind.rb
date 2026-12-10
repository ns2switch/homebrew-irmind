class Irmind < Formula
  desc "Terminal assistant for incident response and forensic analysis"
  homepage "https://github.com/ns2switch/irmind"
  license any_of: ["MIT", "Apache-2.0"]

  # IRMind release: v0.8.4

  on_macos do
    on_arm do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.4/irmind-macos-aarch64", using: :nounzip
      sha256 "00bcd72fffa09ae375b040faa8558f7d03d0ac394578864f9718a25756bfff12"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.4/irmind-evtx-macos-aarch64", using: :nounzip
        sha256 "63a32ba7aa272cd33ba2286f4ec2b5b478e5e66cda6a852b3e7b3ab49dfdf2c8"
      end
    end
    on_intel do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.4/irmind-macos-x86_64", using: :nounzip
      sha256 "974339a44e7231ab11fc719137da19dca5f09c9a93f85ba8c53152695edf5f21"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.4/irmind-evtx-macos-x86_64", using: :nounzip
        sha256 "1b1e62b3b941538b702cda7f5bf3c05f3d6e9c52a16748a0f53baa3eab1f604e"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.4/irmind-linux-aarch64", using: :nounzip
      sha256 "bd9b7215e89f609676fa8346abd1e64e06ccfa367001f89dd2082f59334a4b16"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.4/irmind-evtx-linux-aarch64", using: :nounzip
        sha256 "fd3fa51b07417a0ec5b2a7b34b03c53a8165f33a02d2d5c3928aa064dc7ea601"
      end
    end
    on_intel do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.4/irmind-linux-x86_64", using: :nounzip
      sha256 "30da9d7ad97bb65044e79a5eec1c6b4dcf24f0ce75c770c983ff587bd9a13e7e"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.4/irmind-evtx-linux-x86_64", using: :nounzip
        sha256 "3c433e914f73916e82c2891249ed9212b9cd148b0b311e2cf69c4488454cea8e"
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
