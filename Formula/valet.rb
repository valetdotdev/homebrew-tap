class Valet < Formula
  desc "Valet runs your agents"
  homepage "https://valet.dev"
  version "0.1.122"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/valetdotdev/homebrew-tap/releases/download/valet-cli-v#{version}/valet-cli-#{version}-darwin-arm64.tar.gz"
      sha256 "465f11838e079982b094dbc8e188654cba17d32259285dca3835d574581d4943"
    else
      url "https://github.com/valetdotdev/homebrew-tap/releases/download/valet-cli-v#{version}/valet-cli-#{version}-darwin-amd64.tar.gz"
      sha256 "5fdef4116ef19fdf1224c03c152c3f5c9fa29677f31c73692b086952cda7a574"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/valetdotdev/homebrew-tap/releases/download/valet-cli-v#{version}/valet-cli-#{version}-linux-arm64.tar.gz"
      sha256 "cf2f9a35d493b719c42b51fa286b06986d6ef976e9bae9a912ccd82681a53e9c"
    else
      url "https://github.com/valetdotdev/homebrew-tap/releases/download/valet-cli-v#{version}/valet-cli-#{version}-linux-amd64.tar.gz"
      sha256 "e6b748645e17368eeb2b45cc682ce438965aaf73ef33385e3262f9d37bac1968"
    end
  end

  def install
    bin.install "valet"
  end

  test do
    assert_match "0.1.122", shell_output("#{bin}/valet version")
  end
end
