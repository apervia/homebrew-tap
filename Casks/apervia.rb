# Written by the release workflow of the Apervia CLI. Do not edit.
cask "apervia" do
  version "2026.12.28.1"

  on_macos do
    on_arm do
      sha256 "e776f291908bbc771415fb08d36a173ba148992efa9cacd548614925f5a0d466"
      url "https://downloads.apervia.ai/cli/#{version}/apervia_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "3b0687b54233bda68ddff5d2fb9e3bb1ae373f67cb1f55c363b140c95ebb6f46"
      url "https://downloads.apervia.ai/cli/#{version}/apervia_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "cb239248e43d88d693faba4136b60383832e244a3640b4e40cabfd9b1af56819"
      url "https://downloads.apervia.ai/cli/#{version}/apervia_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "0657955ea8ae1b2fd9d399a597b58369e2889d277bb55b389d7558cc84cf2105"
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
