cask "postern" do
  version "0.5.0"

  on_macos do
    on_intel do
      url "https://github.com/posterndotapp/homebrew-tap/releases/download/v#{version}/postern-#{version}-darwin-x64.tar.gz"
      sha256 "a34d9767f44065e6f9c43fcb2090bdc7d4354e79415b54013f64586cb76d2734"
    end
    on_arm do
      url "https://github.com/posterndotapp/homebrew-tap/releases/download/v#{version}/postern-#{version}-darwin-arm64.tar.gz"
      sha256 "eb1ae6d3874284928527b02810170be5f1ecb28828f01f4f0c9a41eb087b650b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/posterndotapp/homebrew-tap/releases/download/v#{version}/postern-#{version}-linux-x64.tar.gz"
      sha256 "445221afdb11c1d8b80e28d98a5d55595c19ad1783d12e3ab9aa51a6f70efeec"
    end
    on_arm do
      url "https://github.com/posterndotapp/homebrew-tap/releases/download/v#{version}/postern-#{version}-linux-arm64.tar.gz"
      sha256 "4c9668aaf52860fca07dbd022d04b7897bff515247df74df675e878376f09c6f"
    end
  end

  name "Postern"
  desc "Lets agents use your accounts after you allow it on your own devices"
  homepage "https://getpostern.app"

  binary "postern"
  binary "git-remote-postern"

  postflight do
    if OS.mac?
      system_command "/usr/bin/xattr",
                     args: ["-dr", "com.apple.quarantine", "#{staged_path}/postern"],
                     must_succeed: false
    end
  end

  caveats <<~EOS
    Link this computer with the address the Postern app shows (+, Link an agent):
      postern link <address>

    Route Git, gh, cf or wrangler through Postern:
      postern git setup --owner <github-owner>
      postern shim setup
  EOS
end
