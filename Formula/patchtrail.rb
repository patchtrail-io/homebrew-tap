class Patchtrail < Formula
  desc "Automated security CLI for dependency scanning, SBOM/CBOM export, and CI evidence"
  homepage "https://patchtrail.io"
  version "0.1.17"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/patchtrail-io/patchtrail-cli/releases/download/v0.1.17/patchtrail-v0.1.17-darwin-arm64.tar.gz"
      sha256 "429e891831019184a076edb47fd518947c6fed94af44e91c48f07b5beb734e80"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/patchtrail-io/patchtrail-cli/releases/download/v0.1.17/patchtrail-v0.1.17-linux-arm64.tar.gz"
      sha256 "906612ba40dffb892a313a9be822195c9ad199e2cd15bde898fe5809cd4d87b2"
    end
    on_intel do
      url "https://github.com/patchtrail-io/patchtrail-cli/releases/download/v0.1.17/patchtrail-v0.1.17-linux-amd64.tar.gz"
      sha256 "b0fe9f0ff07db341246f96d528696c09596ead9488e10a2ad016c0f98b787a5b"
    end
  end

  def install
    bin.install "patchtrail"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/patchtrail --version")
  end
end
