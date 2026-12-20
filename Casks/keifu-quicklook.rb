cask "keifu-quicklook" do
  version "1.0.0"
  sha256 "49223f6c6d530e01c45e48b5e99bccf4cc7b9a199b9c3df8330a3fbe86d0f71f"

  url "https://github.com/taisukey/keifu-quicklook/releases/download/v#{version}/KeifuQuickLook-#{version}.zip"
  name "Keifu QuickLook"
  desc "Quick Look preview for keifu lineage files on macOS"
  homepage "https://github.com/taisukey/keifu-quicklook"

  app "KeifuQuickLook.app"

  caveats <<~EOS
    Keifu QuickLook is not notarized, so macOS may block it on first launch.
    Right-click the app and choose Open, or remove the quarantine flag:
      xattr -dr com.apple.quarantine /Applications/KeifuQuickLook.app
  EOS
end
