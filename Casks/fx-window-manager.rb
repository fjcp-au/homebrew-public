# frozen_string_literal: true

cask "fx-window-manager" do
  version "1.2.3"
  sha256 "ec9929a9f73272cb35df12c917235fb5957b6731797de78a8cffb88e1e0fbab7"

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
