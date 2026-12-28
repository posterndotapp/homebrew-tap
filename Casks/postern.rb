cask "postern" do
  version "0.9.0"

  on_macos do
    on_intel do
      url "https://github.com/posterndotapp/homebrew-tap/releases/download/v#{version}/postern-#{version}-darwin-x64.tar.gz"
      sha256 "e528328a7db51570e742bd8e50e0d6ca0335aaccecff2737662e1d0b03d5db7f"
    end
    on_arm do
      url "https://github.com/posterndotapp/homebrew-tap/releases/download/v#{version}/postern-#{version}-darwin-arm64.tar.gz"
      sha256 "d165e51d244747d1bfa588e7e71f498911a0c1baf8622f5f34f4c82b54a3e6e6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/posterndotapp/homebrew-tap/releases/download/v#{version}/postern-#{version}-linux-x64.tar.gz"
      sha256 "c8c14472e3a01d44be8fd5d4373ecbdf6763ce55c683150739f18c562ef2a5e6"
    end
    on_arm do
      url "https://github.com/posterndotapp/homebrew-tap/releases/download/v#{version}/postern-#{version}-linux-arm64.tar.gz"
      sha256 "b35108c83b8d7bf5895f16cc570455e08bf6062c18ad023079f97019c3e21270"
    end
  end

  name "Postern"
  desc "Lets agents use your accounts after you allow it on your own devices"
  homepage "https://getpostern.app"

  binary "postern"
  binary "git-remote-postern"

  caveats <<~EOS
    Link this computer with the address the Postern app shows (+, Link an agent):
      postern link <address>

    Route Git, gh, cf or wrangler through Postern:
      postern git setup --owner <github-owner>
      postern shim setup
  EOS
end
