cask "postern" do
  version "0.8.0"

  on_macos do
    on_intel do
      url "https://github.com/posterndotapp/homebrew-tap/releases/download/v#{version}/postern-#{version}-darwin-x64.tar.gz"
      sha256 "a4cbdc7950b1731aca8c57e6c1de40de7699a19316ed60e3826cf802060d51cb"
    end
    on_arm do
      url "https://github.com/posterndotapp/homebrew-tap/releases/download/v#{version}/postern-#{version}-darwin-arm64.tar.gz"
      sha256 "08662726b574744cfc5459868e08212b2776d5cfb8a35f944758882933481442"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/posterndotapp/homebrew-tap/releases/download/v#{version}/postern-#{version}-linux-x64.tar.gz"
      sha256 "22aa0ef59afd7525b9daa8fc891b7e6fc96c5950b791611b82981c3f9cf0df55"
    end
    on_arm do
      url "https://github.com/posterndotapp/homebrew-tap/releases/download/v#{version}/postern-#{version}-linux-arm64.tar.gz"
      sha256 "04031a2af8c230da29dab97aa6d45285382cd9b63ea2fdf5516796824a9f739a"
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
