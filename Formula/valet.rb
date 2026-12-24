class Valet < Formula
  desc "Valet runs your agents"
  homepage "https://valet.dev"
  version "0.1.128"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/valetdotdev/homebrew-tap/releases/download/valet-cli-v#{version}/valet-cli-#{version}-darwin-arm64.tar.gz"
      sha256 "8cfd5fee0f73b3a2ac7606974300ea6b860ebd14211a0f7034450ea6681775f3"
    else
      url "https://github.com/valetdotdev/homebrew-tap/releases/download/valet-cli-v#{version}/valet-cli-#{version}-darwin-amd64.tar.gz"
      sha256 "0ec5926c9c390f324e76c33c24074d2da8fe71da2474b809036d5074a08c3c6b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/valetdotdev/homebrew-tap/releases/download/valet-cli-v#{version}/valet-cli-#{version}-linux-arm64.tar.gz"
      sha256 "8b60560832b9897bb8b871f82206a7c05395c73f96cfbbd96f1af5209f41ca55"
    else
      url "https://github.com/valetdotdev/homebrew-tap/releases/download/valet-cli-v#{version}/valet-cli-#{version}-linux-amd64.tar.gz"
      sha256 "d80b60f27f122a1d7049d726e24f7f26fb724885198bacea8553f3910dd875f3"
    end
  end

  def install
    bin.install "valet"
  end

  test do
    assert_match "0.1.128", shell_output("#{bin}/valet version")
  end
end
