class Patchtrail < Formula
  desc "Automated security CLI for dependency scanning, SBOM/CBOM export, and CI evidence"
  homepage "https://patchtrail.io"
  version "0.1.13"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/patchtrail-io/patchtrail-cli/releases/download/v0.1.13/patchtrail-v0.1.13-darwin-arm64.tar.gz"
      sha256 "e2e634662ef404d3be3962ab795ff5fa12a395682f273727ce1c34cff68cffa9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/patchtrail-io/patchtrail-cli/releases/download/v0.1.13/patchtrail-v0.1.13-linux-arm64.tar.gz"
      sha256 "b620c490aa3f004d7b5ea8a1e1e3d92708698ec781d881503792fad4a6970474"
    end
    on_intel do
      url "https://github.com/patchtrail-io/patchtrail-cli/releases/download/v0.1.13/patchtrail-v0.1.13-linux-amd64.tar.gz"
      sha256 "99e666c6ecb0634869b2aa8d865d80589400d1946a17ca4d4f07235882892087"
    end
  end

  def install
    bin.install "patchtrail"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/patchtrail --version")
  end
end
