# mosse CLI(MD-518):单文件二进制来自公开 tap release;npm 版见 @mosse-ai/cli。
class Mosse < Formula
  desc "Mosse CLI — board, chat and knowledge from the terminal"
  homepage "https://github.com/Weavon-AI/mosse"
  version "0.1.11"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Weavon-AI/homebrew-tap/releases/download/v#{version}/mosse-darwin-arm64.tar.gz"
      sha256 "507c3d94bbe355701749059d7a75045fca23a7d9686bb468ecab59ae777babc9"
    else
      url "https://github.com/Weavon-AI/homebrew-tap/releases/download/v#{version}/mosse-darwin-x64.tar.gz"
      sha256 "41840cdc3af14f2d7ffc5e9e3203c45a64724667024fedb9c8362abaa5712065"
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install "mosse-darwin-arm64" => "mosse"
    else
      bin.install "mosse-darwin-x64" => "mosse"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mosse --version")
  end
end
