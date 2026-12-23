class Valet < Formula
  desc "Valet runs your agents"
  homepage "https://valet.dev"
  version "0.1.125"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/valetdotdev/homebrew-tap/releases/download/valet-cli-v#{version}/valet-cli-#{version}-darwin-arm64.tar.gz"
      sha256 "eec15f55beee033a14504d02e13097e47797de12cc27ce4ca2b917d51a19d993"
    else
      url "https://github.com/valetdotdev/homebrew-tap/releases/download/valet-cli-v#{version}/valet-cli-#{version}-darwin-amd64.tar.gz"
      sha256 "9562beeda5af0f4368e2c54ea39e58c1c192665134c555fe9555714fddb853fc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/valetdotdev/homebrew-tap/releases/download/valet-cli-v#{version}/valet-cli-#{version}-linux-arm64.tar.gz"
      sha256 "74dabb55b82e18522248a34b487a1acca8762be6195e7ae548ebf880788cc5e5"
    else
      url "https://github.com/valetdotdev/homebrew-tap/releases/download/valet-cli-v#{version}/valet-cli-#{version}-linux-amd64.tar.gz"
      sha256 "9a23a95480f4edfee254054945a5e3ca34324f3eca0bf3e5b2b25d5dec68636b"
    end
  end

  def install
    bin.install "valet"
  end

  test do
    assert_match "0.1.125", shell_output("#{bin}/valet version")
  end
end
