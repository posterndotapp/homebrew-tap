cask "postern" do
  version "0.7.0"

  on_macos do
    on_intel do
      url "https://github.com/posterndotapp/homebrew-tap/releases/download/v#{version}/postern-#{version}-darwin-x64.tar.gz"
      sha256 "70542219650826ecf1a725e51e43afb55ea9d119dd3f258216a5e284b300eb60"
    end
    on_arm do
      url "https://github.com/posterndotapp/homebrew-tap/releases/download/v#{version}/postern-#{version}-darwin-arm64.tar.gz"
      sha256 "d22124d369deb937a3d1c508f7a2e2fc8e039f1caea3d6f3f3e0d0cd74bb2b27"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/posterndotapp/homebrew-tap/releases/download/v#{version}/postern-#{version}-linux-x64.tar.gz"
      sha256 "2e9e4592c1b6503294b96a2e0badf9766d1b02be853110bc9afdbe9add4c7b56"
    end
    on_arm do
      url "https://github.com/posterndotapp/homebrew-tap/releases/download/v#{version}/postern-#{version}-linux-arm64.tar.gz"
      sha256 "26c02814ba8d4a6eeba4454fdaaac3cfaac318d9dec85f1eeb61e309d6938d2d"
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
