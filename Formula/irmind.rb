class Irmind < Formula
  desc "Terminal assistant for incident response and forensic analysis"
  homepage "https://github.com/ns2switch/irmind"
  license any_of: ["MIT", "Apache-2.0"]

  # IRMind release: v0.8.13

  on_macos do
    on_arm do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.13/irmind-macos-aarch64", using: :nounzip
      sha256 "5c5af7bec26143b76265e38d8636b06998dfbb94a11cd4d55b38434e64cfe30e"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.13/irmind-evtx-macos-aarch64", using: :nounzip
        sha256 "4c43945cf9fd6648c8ac90fb3b8608c30eca8bbecc4ad3dc5e9ec645eed8416f"
      end
    end
    on_intel do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.13/irmind-macos-x86_64", using: :nounzip
      sha256 "6821e8d4bada05a982737851c4388cdcfe7deda486820de6e4882c99894020ae"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.13/irmind-evtx-macos-x86_64", using: :nounzip
        sha256 "cb3faa73ad49905bad62668886d7e167fff2705a984520713388c250d54f2e1c"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.13/irmind-linux-aarch64", using: :nounzip
      sha256 "febedb0b9a6eb93b149f4af26dde1dd2284a3c2751f90c8d9d3c2cb5bcf0623b"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.13/irmind-evtx-linux-aarch64", using: :nounzip
        sha256 "4441a7b15625e4d9c15a949d0c469601e8a704accacde779fad7787ea2124d41"
      end
    end
    on_intel do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.13/irmind-linux-x86_64", using: :nounzip
      sha256 "096c2cd71804ab339f4520c54edb737cdf536b09a04f71b36ce2e9a5bfc01caa"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.13/irmind-evtx-linux-x86_64", using: :nounzip
        sha256 "47ed911ddee55bde507101e7024c09f4b3ef30aca6cf7a39045905faa2048175"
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
