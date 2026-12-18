class Valet < Formula
  desc "Valet runs your agents"
  homepage "https://valet.dev"
  version "0.1.124"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/valetdotdev/homebrew-tap/releases/download/valet-cli-v#{version}/valet-cli-#{version}-darwin-arm64.tar.gz"
      sha256 "4e147cfe72a7d51a0d09c9d92cceb6e9136fa7a89ecfddbd6e8e6bc943818c67"
    else
      url "https://github.com/valetdotdev/homebrew-tap/releases/download/valet-cli-v#{version}/valet-cli-#{version}-darwin-amd64.tar.gz"
      sha256 "44e9869e34ecab65ab06c7ae22378d11dce82fd9950f49c3160287f9d5be1e53"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/valetdotdev/homebrew-tap/releases/download/valet-cli-v#{version}/valet-cli-#{version}-linux-arm64.tar.gz"
      sha256 "9639a41e437b58028013e78c5ff6a7b7b2b60bf5c9aeeb128238e1aedf972f5f"
    else
      url "https://github.com/valetdotdev/homebrew-tap/releases/download/valet-cli-v#{version}/valet-cli-#{version}-linux-amd64.tar.gz"
      sha256 "a5baa30f58590f32d7c747bf5bb18b33d4a85be1ab354a34fcc6c25b8a116806"
    end
  end

  def install
    bin.install "valet"
  end

  test do
    assert_match "0.1.124", shell_output("#{bin}/valet version")
  end
end
