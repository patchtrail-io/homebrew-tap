class Patchtrail < Formula
  desc "Automated security CLI for dependency scanning, SBOM/CBOM export, and CI evidence"
  homepage "https://patchtrail.io"
  version "0.1.12"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/patchtrail-io/patchtrail-cli/releases/download/v0.1.12/patchtrail-v0.1.12-darwin-arm64.tar.gz"
      sha256 "0706ef461ba701ed2ec565fc69e5061e5120662c824ef6578f17d733c064ee2a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/patchtrail-io/patchtrail-cli/releases/download/v0.1.12/patchtrail-v0.1.12-linux-arm64.tar.gz"
      sha256 "1a4a32be08b8bac1f857b67dd56db50ddd955a8e7306839160767d5521d90d6f"
    end
    on_intel do
      url "https://github.com/patchtrail-io/patchtrail-cli/releases/download/v0.1.12/patchtrail-v0.1.12-linux-amd64.tar.gz"
      sha256 "9fe059c4d4430c5e4be98dfdb251c6a195c81d6f1d713a7fdf42b2398b782f81"
    end
  end

  def install
    bin.install "patchtrail"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/patchtrail --version")
  end
end
