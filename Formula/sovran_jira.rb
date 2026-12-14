class SovranJira < Formula
  desc "Jira Cloud issues for MCP clients, set up with one command"
  homepage "https://github.com/sovran-la/jira"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sovran-la/jira/releases/download/v0.1.0/sovran_jira-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "b17e723ed2377cfe97b47373df0d202c50bc55ba19184bd7a0a06536c9676c9d"
    end
    on_intel do
      url "https://github.com/sovran-la/jira/releases/download/v0.1.0/sovran_jira-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "8ba88a6df01ffdf36b89228f0b99e0fec1be6e792b3a7ce4baf0288abcd01b21"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sovran-la/jira/releases/download/v0.1.0/sovran_jira-0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6fccd858337c6ae0758a759fb749978bd4ef3e92a06e8d9cd1c428803423264d"
    end
    on_intel do
      url "https://github.com/sovran-la/jira/releases/download/v0.1.0/sovran_jira-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2a8c3a891c4708b550b8a040005164c0bb5bb443c46450a87245eb4c8276017e"
    end
  end

  def install
    bin.install "sovran_jira"
  end

  def caveats
    <<~EOS
      To set up Jira and add sovran_jira to your MCP clients, run:
        sovran_jira install
    EOS
  end

  test do
    assert_match "install", shell_output("#{bin}/sovran_jira --help")
  end
end
