class RunnirCli < Formula
  desc "Command-line interface of Runnir for GitHub Actions runs, logs and local runs"
  homepage "https://www.runnir.com/"
  version "0.1.0-alpha.6"
  license "Apache-2.0"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+(?:-(?:alpha|beta)\.\d+)?)$/i)
    strategy :git
  end

  on_macos do
    on_arm do
      url "https://github.com/dil-eight/runnir/releases/download/v#{version}/runnir-cli-#{version}-darwin-arm64.tar.gz"
      sha256 "fdc0f9c66b99ac4e00a69d9331fd5e6619f67d2e0093e3c6b40b507505a3d079"
    end
    on_intel do
      url "https://github.com/dil-eight/runnir/releases/download/v#{version}/runnir-cli-#{version}-darwin-amd64.tar.gz"
      sha256 "cfb811e88c37cb1e89466b4281c390800090eb2625fe7e3e64985f8cb49f605c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dil-eight/runnir/releases/download/v#{version}/runnir-cli-#{version}-linux-arm64.tar.gz"
      sha256 "bad15c7292d7cc98df3e3654e2b1b9689f7d2c006dc3d17d3401b256e6eda957"
    end
    on_intel do
      url "https://github.com/dil-eight/runnir/releases/download/v#{version}/runnir-cli-#{version}-linux-amd64.tar.gz"
      sha256 "6d788d1c4f54d432f5e2efb673ea7126587495c8594577d8f4f38693d06815c3"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"runnir"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/runnir version")
  end
end
