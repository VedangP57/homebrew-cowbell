class Cowbell < Formula
  desc "Hear your Claude Code sessions aloud and talk back, with a local voice"
  homepage "https://github.com/VedangP57/cowbell"
  url "https://github.com/VedangP57/cowbell/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "4f3110bf974989d78b90152d2505fb8dd50df0b6116c0013efc9953d226458ca"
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
