class Irmind < Formula
  desc "Terminal assistant for incident response and forensic analysis"
  homepage "https://github.com/ns2switch/irmind"
  license any_of: ["MIT", "Apache-2.0"]

  # IRMind release: v0.8.7

  on_macos do
    on_arm do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.7/irmind-macos-aarch64", using: :nounzip
      sha256 "8344f357990519ca9819f9cfdc2e8edc48322a760f683971b403eef4a94df90c"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.7/irmind-evtx-macos-aarch64", using: :nounzip
        sha256 "f8e7a0ceadba63077b88df76b7c877c0f16396c4132b5fbe66fcc8fd62007cd1"
      end
    end
    on_intel do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.7/irmind-macos-x86_64", using: :nounzip
      sha256 "03983a6a039ade38775867e5966d2d2d315f66c39734fca6e8e903a1be6cc563"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.7/irmind-evtx-macos-x86_64", using: :nounzip
        sha256 "f6552e9c136f383edc46d5956f1aedece84dcf048e48c3a8e873974262caf455"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.7/irmind-linux-aarch64", using: :nounzip
      sha256 "def3b0942ec6c864512a7549aa22a556efb6a78f5630d060d8235201cece84e4"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.7/irmind-evtx-linux-aarch64", using: :nounzip
        sha256 "5cf6994c4f2ad921a79718eed88f0e1d67585c4d368bd23ea8c6355544ce4968"
      end
    end
    on_intel do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.7/irmind-linux-x86_64", using: :nounzip
      sha256 "44093886dbb0eb3ca85e065241aa39bcac88e9e5277cf61e1ab20eaf8f8b67be"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.7/irmind-evtx-linux-x86_64", using: :nounzip
        sha256 "7a29284c47dbef5a6a3754b48695d8ef1124583e316519c982a3daf151964e0b"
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
