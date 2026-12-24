cask "ward" do
  version "1.0.0"
  sha256 "d03aa46d5c3bd5c6d0b9723fcb0d4b2a6f8393f78a182d99cba637ad820957d6"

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

    After an upgrade the new version starts by itself, once Ward is locked.
    Before removing this cask, run:
      ward uninstall
  EOS
end
