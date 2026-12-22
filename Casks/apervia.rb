# Written by the release workflow of the Apervia CLI. Do not edit.
cask "apervia" do
  version "2026.12.22.1"

  on_macos do
    on_arm do
      sha256 "c11a5fdf7619a1424ef964fa4a32fba686bc0512bb4b920a0b0f4f103075b157"
      url "https://downloads.apervia.ai/cli/#{version}/apervia_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "19e7f2061c91a13fffc0be03b2ab9d6ca9d9ab6f23cf13323a190d6a065c8ce2"
      url "https://downloads.apervia.ai/cli/#{version}/apervia_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "7cffee53011d4746cc97a34a07390c2b1067c4ad63eb567463ff43f81a9fcff5"
      url "https://downloads.apervia.ai/cli/#{version}/apervia_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "bc9da9fe62338e09a0f4be2b13ffd230b33ccfbb2af8c99e5339cccb7d93828a"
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
