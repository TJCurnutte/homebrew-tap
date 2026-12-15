cask "tokenburn" do
  version "2.6.0"
  sha256 "8295d8fb9e33531c449616b5087e865395d330e6a6f873155a8decbbd6c7d7dc"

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
