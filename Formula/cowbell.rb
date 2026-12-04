class Cowbell < Formula
  desc "Hear your Claude Code sessions aloud and talk back, with a local voice"
  homepage "https://github.com/VedangP57/cowbell"
  url "https://github.com/VedangP57/cowbell/archive/refs/tags/v0.1.3.tar.gz"
  sha256 "88f75f3cf3e080a92c3f2da58f91105171124c5caa2d00424b8473b2d296f665"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sequoia
  depends_on "python@3.11"

  def install
    libexec.install Dir["*"]
    (bin/"cowbell").write <<~EOS
      #!/bin/zsh
      export COWBELL_SOURCE="#{opt_libexec}"
      exec "#{opt_libexec}/cowbell" "$@"
    EOS
  end

  def caveats
    <<~EOS
      Finish with:
        cowbell setup
      It downloads the voice and dictation models (about 770 MB), builds and signs the
      menu bar app, and adds the Claude Code hooks. Just one part:
        cowbell setup --only voice      or      cowbell setup --only dictation
      After `brew upgrade cowbell`, run `cowbell setup` again.
      Needs the Xcode command line tools (xcode-select --install).
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cowbell --version")
  end
end
