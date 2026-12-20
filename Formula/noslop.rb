class Noslop < Formula
  desc "Linter that flags AI-sounding patterns in Japanese text"
  homepage "https://github.com/owayo/noslop"
  license "MIT"

  on_macos do
    url "https://github.com/owayo/noslop/releases/download/v26.12.102/noslop-26.12.102-aarch64-apple-darwin.tar.gz"
    sha256 "5b3b3f08407dc674ba02faf7bc61b3c1cb1f932e3aa2d056f4827b2c8aa8555d"
    depends_on arch: :arm64
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/noslop/releases/download/v26.12.102/noslop-26.12.102-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "453cd94b31c10719add80156b58f2bfebc2da4291be5e8dd13ab7d5318e1947f"
    else
      url "https://github.com/owayo/noslop/releases/download/v26.12.102/noslop-26.12.102-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d34eee47e39ae212f88851fc0abae1eb89c253b6756e566d13ee099cdc3e374e"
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
