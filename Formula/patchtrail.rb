class Patchtrail < Formula
  desc "Automated security CLI for dependency scanning, SBOM/CBOM export, and CI evidence"
  homepage "https://patchtrail.io"
  version "0.1.19"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/patchtrail-io/patchtrail-cli/releases/download/v0.1.19/patchtrail-v0.1.19-darwin-arm64.tar.gz"
      sha256 "cf01e82a99923d536b05aa9eaf1dd462d84a890bb1a5eae835dc39f4a3007318"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/patchtrail-io/patchtrail-cli/releases/download/v0.1.19/patchtrail-v0.1.19-linux-arm64.tar.gz"
      sha256 "50cfc52a117a437124d7e560d59fb5598f464ea7c5f7d6314dcdd4e5545a13ed"
    end
    on_intel do
      url "https://github.com/patchtrail-io/patchtrail-cli/releases/download/v0.1.19/patchtrail-v0.1.19-linux-amd64.tar.gz"
      sha256 "c184f2415c978445e00ab517e4dc45d4d423d6a22bb0854fc531432c2bc547dc"
    end
  end

  def install
    bin.install "patchtrail"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/patchtrail --version")
  end
end
