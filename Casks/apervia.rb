# Written by the release workflow of the Apervia CLI. Do not edit.
cask "apervia" do
  version "2026.12.17.1"

  on_macos do
    on_arm do
      sha256 "3b01cd6b52047f61a5e4aedff417ee04c404c93ecfa2d28ff29072894b282118"
      url "https://downloads.apervia.ai/cli/#{version}/apervia_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "e3551d31b342f455b4bb59cb155b10920c95b1dfbe3bb9319b7f68726270d35f"
      url "https://downloads.apervia.ai/cli/#{version}/apervia_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "c5840aa16e3d02789c03c16ea9998d1c5d3b03a111093a0ebe1f3f3a2ff1bb65"
      url "https://downloads.apervia.ai/cli/#{version}/apervia_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "524b632c5a1681a87a708d939c4ed7349b5a5d8af62f8878b53f9ed7dc1b1591"
      url "https://downloads.apervia.ai/cli/#{version}/apervia_linux_amd64.tar.gz"
    end
  end

  name "Apervia CLI"
  desc "Deploy and operate apps on Apervia"
  homepage "https://apervia.ai/"

  livecheck do
    url "https://downloads.apervia.ai/cli/latest"
    regex(/(\d+(?:\.\d+)+)/)
  end

  binary "apervia"
  binary "apervia", target: "apv"
  binary "apervia", target: "docker-credential-apervia"
end
