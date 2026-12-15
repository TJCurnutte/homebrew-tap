cask "tokenburn" do
  version "3.0.2"
  sha256 "739cc4616cde2204e89a995c764a586c0010afa1e0d4778fd04ee40c06946d38"

  url "https://github.com/TJCurnutte/tokenburn/releases/download/v#{version}/TokenBurn.zip"
  name "TokenBurn"
  desc "Live LiteLLM and local AI harness token usage (tok/s & $/hr) for macOS"
  homepage "https://tokenburn.neural-forge.io/"

  depends_on macos: :ventura

  app "TokenBurn.app"

  if respond_to?(:postflight_steps)
    postflight_steps do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/TokenBurn.app"]
    end
  else
    postflight do
      system_command "/usr/bin/xattr",
                     args: ["-dr", "com.apple.quarantine", "#{appdir}/TokenBurn.app"],
                     sudo: false
    end
  end

  zap trash: [
    "~/.config/tokenburn",
    "~/Library/Application Support/TokenBurn",
    "~/Library/Preferences/local.tokenburn.plist",
  ]
end
