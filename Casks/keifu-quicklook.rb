cask "keifu-quicklook" do
  version "1.1.0"
  sha256 "523900524abeea0c296e4a3a333d481f719c4034e601249aaf7080badf0fb559"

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
