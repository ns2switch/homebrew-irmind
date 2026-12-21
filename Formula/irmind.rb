class Irmind < Formula
  desc "Terminal assistant for incident response and forensic analysis"
  homepage "https://github.com/ns2switch/irmind"
  license any_of: ["MIT", "Apache-2.0"]

  # IRMind release: v0.8.12

  on_macos do
    on_arm do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.12/irmind-macos-aarch64", using: :nounzip
      sha256 "61eea41e8b753ce2cbf606cbc300cdc6b7ce7afc1d133edde3dcec9e9eab9e24"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.12/irmind-evtx-macos-aarch64", using: :nounzip
        sha256 "ec479426e76f0aef8cc13307e144fdf246c6db2e84b9d8177ceecbfac0d8e743"
      end
    end
    on_intel do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.12/irmind-macos-x86_64", using: :nounzip
      sha256 "bee4aeb81ceca49befda248d3b9af2f5f25f17f511df38068986516042769dbf"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.12/irmind-evtx-macos-x86_64", using: :nounzip
        sha256 "9c06ec4837c0dd6387b3d420b1edd7fd8299f8c18666a5c31b9e6359d0e77e83"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.12/irmind-linux-aarch64", using: :nounzip
      sha256 "f87083762b69a6966242bbacd6cab66791ffb1d5da2ab38b8f626e4b1321c085"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.12/irmind-evtx-linux-aarch64", using: :nounzip
        sha256 "4d056e1830cf7093a69f153f88f05c66f05150d7ae62fd2c85412ae34d9597af"
      end
    end
    on_intel do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.12/irmind-linux-x86_64", using: :nounzip
      sha256 "666ccc79c084558df4b0a98b908c4e98bf5685bc0d03ad947d3d10b5cc35a450"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.12/irmind-evtx-linux-x86_64", using: :nounzip
        sha256 "fdbd7e51ca01af549ee086924eca3556a439ed9f44a0bcedab75541d359970a3"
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
