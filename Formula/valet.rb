class Valet < Formula
  desc "Valet runs your agents"
  homepage "https://valet.dev"
  version "0.1.121"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/valetdotdev/homebrew-tap/releases/download/valet-cli-v#{version}/valet-cli-#{version}-darwin-arm64.tar.gz"
      sha256 "b9bea5106bf51fc31fdf3c05e4e5ee8c5183181594dca281227f2dcedc0b1fb2"
    else
      url "https://github.com/valetdotdev/homebrew-tap/releases/download/valet-cli-v#{version}/valet-cli-#{version}-darwin-amd64.tar.gz"
      sha256 "72ccac5fd39e120b9ca52d9159a97c84e5b12a5de1bce9ecc29b2134247d23fd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/valetdotdev/homebrew-tap/releases/download/valet-cli-v#{version}/valet-cli-#{version}-linux-arm64.tar.gz"
      sha256 "842cd4ec09218ab90dc7ded706725b57a27ad88b09741b4ba463a576ab8741ba"
    else
      url "https://github.com/valetdotdev/homebrew-tap/releases/download/valet-cli-v#{version}/valet-cli-#{version}-linux-amd64.tar.gz"
      sha256 "36d28fc6b0c3d044a36a8f0e1cdff045a842d673b5374a81830a14b551ca44d4"
    end
  end

  def install
    bin.install "valet"
  end

  test do
    assert_match "0.1.121", shell_output("#{bin}/valet version")
  end
end
