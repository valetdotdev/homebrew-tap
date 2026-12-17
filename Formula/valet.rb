class Valet < Formula
  desc "Valet runs your agents"
  homepage "https://valet.dev"
  version "0.1.123"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/valetdotdev/homebrew-tap/releases/download/valet-cli-v#{version}/valet-cli-#{version}-darwin-arm64.tar.gz"
      sha256 "c28fa82cd27ee49d9706687c3298e671b7b888204347c944b89ff74097a85e95"
    else
      url "https://github.com/valetdotdev/homebrew-tap/releases/download/valet-cli-v#{version}/valet-cli-#{version}-darwin-amd64.tar.gz"
      sha256 "447bdd3831c282489acbfcc11fb92f5cada53ab4a6d9f47c19b6325899b97ed5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/valetdotdev/homebrew-tap/releases/download/valet-cli-v#{version}/valet-cli-#{version}-linux-arm64.tar.gz"
      sha256 "46415c3a2be98e27ae76b4605b7aa7b8ff363edcc488e7ee1141343e951ca742"
    else
      url "https://github.com/valetdotdev/homebrew-tap/releases/download/valet-cli-v#{version}/valet-cli-#{version}-linux-amd64.tar.gz"
      sha256 "3f90bec8fb0862eda820a68d4f4ee37c754fb95d328bd64901a6e1af0bf5c014"
    end
  end

  def install
    bin.install "valet"
  end

  test do
    assert_match "0.1.123", shell_output("#{bin}/valet version")
  end
end
