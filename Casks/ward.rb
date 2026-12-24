cask "ward" do
  version "1.1.0"
  sha256 "2045c0e5e6d5d2e015f8bb4d59e3e2b504ed7bfd0a00203412c584db26531f68"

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
