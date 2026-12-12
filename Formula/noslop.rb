class Noslop < Formula
  desc "Linter that flags AI-sounding patterns in Japanese text"
  homepage "https://github.com/owayo/noslop"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/noslop/releases/download/v26.12.101/noslop-aarch64-apple-darwin.tar.gz"
      sha256 "c653844221d387aae82ab19c12b3d6f4c6230d554dcbc0e49406e8a11f8f379f"
    else
      url "https://github.com/owayo/noslop/releases/download/v26.12.101/noslop-x86_64-apple-darwin.tar.gz"
      sha256 "0b0e15d06fec286390bf1079ed33a4e96c84d48c0f4f71d3f0c90224a76cb69a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/noslop/releases/download/v26.12.101/noslop-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4e4e1be74ff6569319c817b554659d0082ea34f508e50abef9d380a809c6ecea"
    else
      url "https://github.com/owayo/noslop/releases/download/v26.12.101/noslop-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8dd6ff3ee51844bce23cb2f5101d2534eb874d5e238f36634900d0987547ab8b"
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
