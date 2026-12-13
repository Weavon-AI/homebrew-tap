# mosse CLI(MD-518):单文件二进制来自公开 tap release;npm 版见 @mosse-ai/cli。
class Mosse < Formula
  desc "Mosse CLI — board, chat and knowledge from the terminal"
  homepage "https://github.com/Weavon-AI/mosse"
  version "0.1.8"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Weavon-AI/homebrew-tap/releases/download/v#{version}/mosse-darwin-arm64.tar.gz"
      sha256 "979ef2cd5c0dd04e0d596ed1d5747c797fbaf8c13465e1bd5b1119e10c2dc901"
    else
      url "https://github.com/Weavon-AI/homebrew-tap/releases/download/v#{version}/mosse-darwin-x64.tar.gz"
      sha256 "7e193bef52cf82df3601d3ab41b91563c89847c6f1648d42a5fb25db3ae5a402"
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
