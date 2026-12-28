cask "postern" do
  version "0.10.0"

  on_macos do
    on_intel do
      url "https://github.com/posterndotapp/homebrew-tap/releases/download/v#{version}/postern-#{version}-darwin-x64.tar.gz"
      sha256 "b8e4a7e67d33ec73c175b9d293c8566534641da76f68b9da262f90a6a5531981"
    end
    on_arm do
      url "https://github.com/posterndotapp/homebrew-tap/releases/download/v#{version}/postern-#{version}-darwin-arm64.tar.gz"
      sha256 "a846f3fcd25e426719e5ed428cc7bdada7c2691810a84126d06bb8b67b0c9999"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/posterndotapp/homebrew-tap/releases/download/v#{version}/postern-#{version}-linux-x64.tar.gz"
      sha256 "9755fcc641075a5c1ccff41e453682eb2b1b0a46bfcf0566a831e7a057634ebb"
    end
    on_arm do
      url "https://github.com/posterndotapp/homebrew-tap/releases/download/v#{version}/postern-#{version}-linux-arm64.tar.gz"
      sha256 "1d7bcece01b50c977a4a76744f456597b4ced8e56a3db38d06f802ccc384e10b"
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
