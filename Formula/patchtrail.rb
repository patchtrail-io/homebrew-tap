class Patchtrail < Formula
  desc "Automated security CLI for dependency scanning, SBOM/CBOM export, and CI evidence"
  homepage "https://patchtrail.io"
  version "0.1.14"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/patchtrail-io/patchtrail-cli/releases/download/v0.1.14/patchtrail-v0.1.14-darwin-arm64.tar.gz"
      sha256 "3cd6bbd3a8f41b13abba74b914c45ef844b46d33b25d63457b710e705e25d3d7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/patchtrail-io/patchtrail-cli/releases/download/v0.1.14/patchtrail-v0.1.14-linux-arm64.tar.gz"
      sha256 "a0416d2b738aa3f304c29fe25a2288681af162a6ea30fe87b48aebc4a23b0d85"
    end
    on_intel do
      url "https://github.com/patchtrail-io/patchtrail-cli/releases/download/v0.1.14/patchtrail-v0.1.14-linux-amd64.tar.gz"
      sha256 "4ecced427192957b87cd80f318dfefb4a9d010b083bfae00afcd14cbecb2e0c7"
    end
  end

  def install
    bin.install "patchtrail"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/patchtrail --version")
  end
end
