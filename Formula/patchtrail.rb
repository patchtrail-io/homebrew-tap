class Patchtrail < Formula
  desc "Automated security CLI for dependency scanning, SBOM/CBOM export, and CI evidence"
  homepage "https://patchtrail.io"
  version "0.1.20"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/patchtrail-io/patchtrail-cli/releases/download/v0.1.20/patchtrail-v0.1.20-darwin-arm64.tar.gz"
      sha256 "6ddf15e92c1fc894b799ca53df603b21f6a47a2f2abf3ef98b4014589bbbaf58"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/patchtrail-io/patchtrail-cli/releases/download/v0.1.20/patchtrail-v0.1.20-linux-arm64.tar.gz"
      sha256 "6ddd973d053a08cf903c4f00c4508dca7cfe3afb5d87282f8db4309c9a388de7"
    end
    on_intel do
      url "https://github.com/patchtrail-io/patchtrail-cli/releases/download/v0.1.20/patchtrail-v0.1.20-linux-amd64.tar.gz"
      sha256 "cd024883645592be2d9940677f2cf48aa15ccf113d147f8a39b2be2315ebe50c"
    end
  end

  def install
    bin.install "patchtrail"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/patchtrail --version")
  end
end
