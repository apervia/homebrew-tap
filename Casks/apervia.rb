# Written by the release workflow of the Apervia CLI. Do not edit.
cask "apervia" do
  version "2026.12.14.1"

  on_macos do
    on_arm do
      sha256 "cc0ecc8c67a9b4bfa2d7c7a8c37198bc48cb86f0d6ab809c7d68585e59a77574"
      url "https://downloads.apervia.ai/cli/#{version}/apervia_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "8273c00e760993f1b4e19d4e396fb365fedd4b7c2df0af2af585a44b5dee7f9c"
      url "https://downloads.apervia.ai/cli/#{version}/apervia_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "06bbdbc87004ef2b9c33c1e78f47fae70eef39d1aabc2f79946988ebe7888c96"
      url "https://downloads.apervia.ai/cli/#{version}/apervia_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "edfc6f360255b72d6d34e54bcadefafc64ae963993407798005df78dde51d48b"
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
