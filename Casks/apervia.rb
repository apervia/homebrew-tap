# Written by the release workflow of the Apervia CLI. Do not edit.
cask "apervia" do
  version "2026.12.27.1"

  on_macos do
    on_arm do
      sha256 "ddb93254e3a25543aea1171987e43e73bd305625bdb1baa506a9876837c91c15"
      url "https://downloads.apervia.ai/cli/#{version}/apervia_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "f04f29c85e7b6da0cb32d168bc9ccc70cc44652dea65f4e646edae74d73ae9e3"
      url "https://downloads.apervia.ai/cli/#{version}/apervia_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "9b66650f6147ba730b16dfca6c808845e393875e6f6291c06a439acaa284302b"
      url "https://downloads.apervia.ai/cli/#{version}/apervia_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "792b83025145358325b9432681a455856c442a9f543079d00fbc6b68a51064df"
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
