class Patchtrail < Formula
  desc "Automated security CLI for dependency scanning, SBOM/CBOM export, and CI evidence"
  homepage "https://patchtrail.io"
  version "0.1.16"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/patchtrail-io/patchtrail-cli/releases/download/v0.1.16/patchtrail-v0.1.16-darwin-arm64.tar.gz"
      sha256 "5d80bd137c5f9e2e63b94fcbf8fdb8195d82552d14c453feb10504e3e435c25f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/patchtrail-io/patchtrail-cli/releases/download/v0.1.16/patchtrail-v0.1.16-linux-arm64.tar.gz"
      sha256 "3e2d7ae504e9c74e43ae6896c706664a5e2c7c5c8e8084357c931b8941a9d93c"
    end
    on_intel do
      url "https://github.com/patchtrail-io/patchtrail-cli/releases/download/v0.1.16/patchtrail-v0.1.16-linux-amd64.tar.gz"
      sha256 "24cf2097b9da7cf8ceda004150863d8997ddd86554191fb6957c88d88e87dc47"
    end
  end

  def install
    bin.install "patchtrail"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/patchtrail --version")
  end
end
