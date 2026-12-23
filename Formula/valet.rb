class Valet < Formula
  desc "Valet runs your agents"
  homepage "https://valet.dev"
  version "0.1.126"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/valetdotdev/homebrew-tap/releases/download/valet-cli-v#{version}/valet-cli-#{version}-darwin-arm64.tar.gz"
      sha256 "5e7eec20fbeb8ec4ad31ad64b1e13f29075dbb91abaee2376cf351a8bea06aea"
    else
      url "https://github.com/valetdotdev/homebrew-tap/releases/download/valet-cli-v#{version}/valet-cli-#{version}-darwin-amd64.tar.gz"
      sha256 "b8da71c6cf435b789c574113a4bb12b8325e2104b6a01a7f5bbc6d8d2f247296"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/valetdotdev/homebrew-tap/releases/download/valet-cli-v#{version}/valet-cli-#{version}-linux-arm64.tar.gz"
      sha256 "1b347fecdeaa8d41de7a0ff60b54de71b5652dd08c3bc7d05f69a1ccd55c9590"
    else
      url "https://github.com/valetdotdev/homebrew-tap/releases/download/valet-cli-v#{version}/valet-cli-#{version}-linux-amd64.tar.gz"
      sha256 "917b66db07591daef82ab81817ea7b16c3a38ab720b45577018bece227edb6ba"
    end
  end

  def install
    bin.install "valet"
  end

  test do
    assert_match "0.1.126", shell_output("#{bin}/valet version")
  end
end
