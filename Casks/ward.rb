cask "ward" do
  version "1.3.0"
  sha256 "7285ef97300280e73374bce1925deed893bbca8897cc80933dc615e4820fd79e"

  url "https://github.com/ehazlett/ward/releases/download/v#{version}/Ward-#{version}.zip"
  name "Ward"
  desc "Broker for SSH keys and environment variables, unlocked with Touch ID"
  homepage "https://github.com/ehazlett/ward"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Ward.app"
  binary "#{appdir}/Ward.app/Contents/MacOS/ward"

  # There is no uninstall stanza: Homebrew would run it at each upgrade too, and stop Ward for good.
  # There is no zap stanza: ~/.local/share/ward holds the only copy of the person's keys.

  caveats <<~EOS
    To start Ward now and at each login:
      ward install

    After an upgrade the new version starts by itself, once nothing is unlocked or approved.
    Before removing this cask, run:
      ward uninstall
  EOS
end
