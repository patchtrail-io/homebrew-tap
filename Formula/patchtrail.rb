class Patchtrail < Formula
  desc "Automated security CLI for dependency scanning, SBOM/CBOM export, and CI evidence"
  homepage "https://patchtrail.io"
  version "0.1.18"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/patchtrail-io/patchtrail-cli/releases/download/v0.1.18/patchtrail-v0.1.18-darwin-arm64.tar.gz"
      sha256 "669f804a67a6063b91a75f9943a067fa9fb2b8b1ff7fdf5a28d14b10de399b9d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/patchtrail-io/patchtrail-cli/releases/download/v0.1.18/patchtrail-v0.1.18-linux-arm64.tar.gz"
      sha256 "1767ad23d17b3aee5e6d34e238e9b171985b32c71625ba982214554285662d71"
    end
    on_intel do
      url "https://github.com/patchtrail-io/patchtrail-cli/releases/download/v0.1.18/patchtrail-v0.1.18-linux-amd64.tar.gz"
      sha256 "563cf1b6016614cb82cd51f1053778f1533a3a875c6079dae90ddea1cf733d21"
    end
  end

  def install
    bin.install "patchtrail"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/patchtrail --version")
  end
end
