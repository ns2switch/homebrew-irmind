class Irmind < Formula
  desc "Terminal assistant for incident response and forensic analysis"
  homepage "https://github.com/ns2switch/irmind"
  license any_of: ["MIT", "Apache-2.0"]

  # IRMind release: v0.8.15

  on_macos do
    on_arm do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.15/irmind-macos-aarch64", using: :nounzip
      sha256 "992f0cf600cf4e96a58274215e6a71b0e4656666052bb533a68988ccb21eb287"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.15/irmind-evtx-macos-aarch64", using: :nounzip
        sha256 "a003d11ab78c257dd1eb3f6b40c35cb6cc113bb72675f27630b0ba508773463f"
      end
    end
    on_intel do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.15/irmind-macos-x86_64", using: :nounzip
      sha256 "669b5b179706ecc2bc125a857f9e4b2606526a1566e5c2cd8059764d929dce36"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.15/irmind-evtx-macos-x86_64", using: :nounzip
        sha256 "dda03f1e4ea360effa50828b93eba3511f7417d8cefa4b09ab069459a685b6f5"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.15/irmind-linux-aarch64", using: :nounzip
      sha256 "982a4b69d2578323051696b54818eea4ca75f19e9d90c2a9a3428bbfa1f1b520"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.15/irmind-evtx-linux-aarch64", using: :nounzip
        sha256 "2c2d5908676a7a4e186e294a35f2a945bf3270ecd637b9b0ae68f3fcb628c44c"
      end
    end
    on_intel do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.15/irmind-linux-x86_64", using: :nounzip
      sha256 "38f70298f142dc722c5dc67ae67faa86c4368051234e64495b66ec8108419fcf"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.15/irmind-evtx-linux-x86_64", using: :nounzip
        sha256 "a78cefa16e853d6d3d648df5dea9aa046d64db3b81a420dab72f56102f0f2ba6"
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
