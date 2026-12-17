# mosse CLI(MD-518):单文件二进制来自公开 tap release;npm 版见 @mosse-ai/cli。
class Mosse < Formula
  desc "Mosse CLI — board, chat and knowledge from the terminal"
  homepage "https://github.com/Weavon-AI/mosse"
  version "0.1.9"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Weavon-AI/homebrew-tap/releases/download/v#{version}/mosse-darwin-arm64.tar.gz"
      sha256 "6613053a4e924cbfd5afae85d187db6fc6bb7054f8af0947eb9eb749ce1c6a13"
    else
      url "https://github.com/Weavon-AI/homebrew-tap/releases/download/v#{version}/mosse-darwin-x64.tar.gz"
      sha256 "ce86c95247f0c59dbe27a1be17f429a29fa6633713b97efa0e51555ce139a471"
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
