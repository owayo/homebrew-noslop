class Noslop < Formula
  desc "Linter that flags AI-sounding patterns in Japanese text"
  homepage "https://github.com/owayo/noslop"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/noslop/releases/download/v26.12.100/noslop-aarch64-apple-darwin.tar.gz"
      sha256 "177ebacdcd95f88db69cde6ed1cd99edbbc7a209cb8f2a6edc426bed0ff9b0fe"
    else
      url "https://github.com/owayo/noslop/releases/download/v26.12.100/noslop-x86_64-apple-darwin.tar.gz"
      sha256 "7b30beb0a61b28d92fb96131fa6762c5e7013e947c45d87dca83f93ddadd0573"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/noslop/releases/download/v26.12.100/noslop-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9a761e2ade9b88d9b621ff20395a9105b195eb6067e3b440d247341eb1cc34b9"
    else
      url "https://github.com/owayo/noslop/releases/download/v26.12.100/noslop-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b45eb89fa3880379597230e545887dc9c14f0bd643435bb6214cb19adf4ade74"
    end
  end

  def install
    bin.install "noslop"
    # LICENSE は Homebrew が自動で入れる。同梱の辞書と文法の表示は名前が決まった形でないので明示する
    prefix.install "THIRD_PARTY_NOTICES.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/noslop --version")
    (testpath/"draft.md").write "まとめると、この方針が大切だと言えるでしょう。\n"
    output = shell_output("#{bin}/noslop check --no-config --format json draft.md")
    assert_match(/"ruleId":\s*"P01"/, output)
  end
end
