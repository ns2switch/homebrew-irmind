class Irmind < Formula
  desc "Terminal assistant for incident response and forensic analysis"
  homepage "https://github.com/ns2switch/irmind"
  license any_of: ["MIT", "Apache-2.0"]

  # IRMind release: v0.8.6

  on_macos do
    on_arm do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.6/irmind-macos-aarch64", using: :nounzip
      sha256 "e518d0e43d840f670ed42ddb95e8caaf27bcbc9fc553b3fe0336c856387c0a84"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.6/irmind-evtx-macos-aarch64", using: :nounzip
        sha256 "8abf1f762875c5e6638528fb0a4b05c78d01687b77449e894d2f76a3071dd496"
      end
    end
    on_intel do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.6/irmind-macos-x86_64", using: :nounzip
      sha256 "e5762d785190bdd03df3e38f3d0c560768b81f8e232fd53e4c914f431f136297"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.6/irmind-evtx-macos-x86_64", using: :nounzip
        sha256 "b1a3f1c7ec166b0e1a550db97df3ee9e42f4b2cba850912bf13a056ae12f2e6f"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.6/irmind-linux-aarch64", using: :nounzip
      sha256 "a4e6d0153f1a9e12ca88a174bac05fd1e371fc2e833cbd7335ee98635fbd922c"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.6/irmind-evtx-linux-aarch64", using: :nounzip
        sha256 "fe65faad35876804e2168e60dcbfeef4d831e7d9deb2b3be3b954980b77ab97b"
      end
    end
    on_intel do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.6/irmind-linux-x86_64", using: :nounzip
      sha256 "fe000115012759b9780667f312c7ad41f836dcb4024cf789c152df7379cfebb2"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.6/irmind-evtx-linux-x86_64", using: :nounzip
        sha256 "61aa1049e3de2a83a77e42a279412409962123387f01df6fcd58983295d1fa5a"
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
