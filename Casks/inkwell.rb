# This file lives in: tenorio-labs/homebrew-tap → Casks/inkwell.rb

# It is auto-updated by .github/workflows/distribute.yml on each release.
# Copy it to your tap repo as the initial version.

cask "inkwell" do
  version "0.1.0"

  if Hardware::CPU.arm?
    url "https://github.com/tenorio-labs/inkwell/releases/download/v#{version}/Inkwell_#{version}_aarch64.dmg"
    sha256 "REPLACE_WITH_ARM_SHA256"
  else
    url "https://github.com/tenorio-labs/inkwell/releases/download/v#{version}/Inkwell_#{version}_x64.dmg"
    sha256 "REPLACE_WITH_X64_SHA256"
  end

  name "Inkwell"
  desc "Note-taking app with drawing support"
  homepage "https://github.com/tenorio-labs/inkwell"

  app "Inkwell.app"

  zap trash: [
    "~/Library/Application Support/com.luisp.inkwell",
    "~/Library/Logs/com.luisp.inkwell",
    "~/Library/Preferences/com.luisp.inkwell.plist",
    "~/Library/Saved Application State/com.luisp.inkwell.savedState",
    "~/Library/WebKit/com.luisp.inkwell",
  ]
end
