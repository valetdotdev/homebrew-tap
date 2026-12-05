class Valet < Formula
  desc "Valet runs your agents"
  homepage "https://valet.dev"
  version "0.1.120"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/valetdotdev/homebrew-tap/releases/download/valet-cli-v#{version}/valet-cli-#{version}-darwin-arm64.tar.gz"
      sha256 "36982e79dec2ccbac20014c9d433c19c1c99f554cf186e576623394d3b1aa6b8"
    else
      url "https://github.com/valetdotdev/homebrew-tap/releases/download/valet-cli-v#{version}/valet-cli-#{version}-darwin-amd64.tar.gz"
      sha256 "c465dc3536bc1eda7f9d26e9b2596247d615e66a7d96b32f12e5c68501c7a513"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/valetdotdev/homebrew-tap/releases/download/valet-cli-v#{version}/valet-cli-#{version}-linux-arm64.tar.gz"
      sha256 "0ad92fadde013ba6a7b988b2656a936495f9310c8e10b02265f05452a01c9602"
    else
      url "https://github.com/valetdotdev/homebrew-tap/releases/download/valet-cli-v#{version}/valet-cli-#{version}-linux-amd64.tar.gz"
      sha256 "5b6098cf7b57ed7a7d08937ad857796d7fc9247e2af6e4ffa5c4d560abe648fd"
    end
  end

  def install
    bin.install "valet"
  end

  test do
    assert_match "0.1.120", shell_output("#{bin}/valet version")
  end
end
