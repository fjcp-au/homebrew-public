# frozen_string_literal: true

cask "fx-window-manager" do
  version "1.2.2"
  sha256 "514159507fd09cde058753fa0250d8267e20cbbb8ee10df012dfc256162493c2"

  url "https://github.com/fjcp-au/fx-window-manager/releases/download/v#{version}/fx-window-manager-#{version}.zip"
  name "fx-window-manager"
  desc "Snap dragged windows to halves, quarters, the middle or full screen"
  homepage "https://github.com/fjcp-au/fx-window-manager"

  depends_on macos: :sonoma

  app "fx-window-manager.app"

  # The app is not notarized: without this macOS blocks the first launch of a downloaded copy.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/fx-window-manager.app"]
  end
end
