class Irmind < Formula
  desc "Terminal assistant for incident response and forensic analysis"
  homepage "https://github.com/ns2switch/irmind"
  license any_of: ["MIT", "Apache-2.0"]

  # IRMind release: v0.8.5

  on_macos do
    on_arm do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.5/irmind-macos-aarch64", using: :nounzip
      sha256 "5a416d751032b615b87cc6dc2ed84b0007a17bdf7cd17127eb47540bdcec2055"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.5/irmind-evtx-macos-aarch64", using: :nounzip
        sha256 "32c033c839f32895310187922f38dc2c3165d3abc2cb9a02c6efc0fde164dd52"
      end
    end
    on_intel do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.5/irmind-macos-x86_64", using: :nounzip
      sha256 "3dbe3f5cfd23e85c6c3d4af644310da60c574e50aaa539d95fbe54040b482034"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.5/irmind-evtx-macos-x86_64", using: :nounzip
        sha256 "db8b12d1543771f97a6a18d9b65a41fa856e449cad6b58d62aa8ab6d1bdd1e3f"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.5/irmind-linux-aarch64", using: :nounzip
      sha256 "ea365214d214224f9a119c2150dcc7bf88a645788ce53f29cabfacda0ab61a0c"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.5/irmind-evtx-linux-aarch64", using: :nounzip
        sha256 "ec129388623931a9bbf8a72d47bd2156ff99c11f7c1f0a751866a78990b07a11"
      end
    end
    on_intel do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.5/irmind-linux-x86_64", using: :nounzip
      sha256 "b9bdd6ae91fad9ae90c5af65553e3ae669d550f2020451056ba5ce3c8773e067"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.5/irmind-evtx-linux-x86_64", using: :nounzip
        sha256 "fc0cb3d4b5d80fcf0ffc639bbfdb927c9192cd4c8fc6c8d21d76d3bbee00f9c4"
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
