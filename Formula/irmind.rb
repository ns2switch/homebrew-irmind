class Irmind < Formula
  desc "Terminal assistant for incident response and forensic analysis"
  homepage "https://github.com/ns2switch/irmind"
  license any_of: ["MIT", "Apache-2.0"]

  # IRMind release: v0.8.14

  on_macos do
    on_arm do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.14/irmind-macos-aarch64", using: :nounzip
      sha256 "7ddc24e68b56fe9d9e8f8dda99b98ceb9a9da257b49700ab9562e37fc124766d"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.14/irmind-evtx-macos-aarch64", using: :nounzip
        sha256 "78fa8be54c9553f4609b67975cada63ce94ab62ec9e170b532b5279f0d2e4474"
      end
    end
    on_intel do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.14/irmind-macos-x86_64", using: :nounzip
      sha256 "4bb3329307bf1ef0368144ee1fa6b3ca22d500be1d569607ca11cb1a1fac0e48"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.14/irmind-evtx-macos-x86_64", using: :nounzip
        sha256 "3ed62c9d5c05dd897cb6812d74ca5d174496a8af9f5a1990bdeff04710cf8830"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.14/irmind-linux-aarch64", using: :nounzip
      sha256 "c51b3d0336bac64eec947193b4b16e314cd06cfeb57344850697e795f9dd5f0e"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.14/irmind-evtx-linux-aarch64", using: :nounzip
        sha256 "7b9612f711b6f96d89335b5468eda9b3eafbb10c5fcbc7a2221dc1d90f2ec57d"
      end
    end
    on_intel do
      url "https://github.com/ns2switch/irmind/releases/download/v0.8.14/irmind-linux-x86_64", using: :nounzip
      sha256 "231e8e44afe68bc27f2953ce8a5be9779444505259e087bc0a8ac8103d1ea96c"

      resource "irmind-evtx" do
        url "https://github.com/ns2switch/irmind/releases/download/v0.8.14/irmind-evtx-linux-x86_64", using: :nounzip
        sha256 "a84fccc5c073017320b0d6b67a57ff1193a79ebdb2fc4778cdae6edccd4d0064"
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
