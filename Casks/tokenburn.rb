cask "tokenburn" do
  version "2.5.2"
  sha256 "30b1c14da69bd567f7c925acedb0914c4ddaba7007d11a29b0c0633ae9d9f777"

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
