class Buzzjam < Formula
  include Language::Python::Virtualenv

  desc "Lyrics-synced music playback platform with CLI and web interfaces"
  homepage "https://github.com/nikanjuri/buzzjam"
  url "https://github.com/nikanjuri/buzzjam/archive/refs/tags/v3.0.0.tar.gz"
  sha256 "56a8598b6393f507eb75f97efb0adc47c9a50007094224aab2157e15cf1a4fa2"
  license "MIT"

  depends_on "python@3.12"

  def install
    venv = virtualenv_create(libexec, "python3.12")
    venv.pip_install buildpath
    venv.pip_install_and_link buildpath
  end

  test do
    assert_match "Buzzjam unified CLI", shell_output("#{bin}/buzzjam --help")
  end
end