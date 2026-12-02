class Valet < Formula
  desc "Valet runs your agents"
  homepage "https://valet.dev"
  version "0.1.119"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/valetdotdev/homebrew-tap/releases/download/valet-cli-v#{version}/valet-cli-#{version}-darwin-arm64.tar.gz"
      sha256 "6a796c53e341b5c7ba12fe4c84b0c6aaa3314eee1d159354772e94fbff54e834"
    else
      url "https://github.com/valetdotdev/homebrew-tap/releases/download/valet-cli-v#{version}/valet-cli-#{version}-darwin-amd64.tar.gz"
      sha256 "8b4c72c36c446aca4c5304037f55665d278d74e21689dfa3dd7f7c631f434a0e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/valetdotdev/homebrew-tap/releases/download/valet-cli-v#{version}/valet-cli-#{version}-linux-arm64.tar.gz"
      sha256 "ff7d814f99157c1d70de0229559d288e893116eec66d2af782b1aa7e68e0b7e8"
    else
      url "https://github.com/valetdotdev/homebrew-tap/releases/download/valet-cli-v#{version}/valet-cli-#{version}-linux-amd64.tar.gz"
      sha256 "101226b107df04050a011ab53ed10f2a7a9af7b14f14371ce05c559ca3791215"
    end
  end

  def install
    bin.install "valet"
  end

  test do
    assert_match "0.1.119", shell_output("#{bin}/valet version")
  end
end
