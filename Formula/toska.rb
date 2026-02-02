class Toska < Formula
  desc "Disk-backed string KV store with HTTP/JSON API"
  homepage "https://github.com/abstractivemachines/toska_store"
  url "https://github.com/abstractivemachines/toska_store/archive/refs/tags/v0.9.1.tar.gz"
  sha256 "9ad650cc7c2d3676cbf09a3ca05aa7710afa70b3ea8e712e15818daeaf70f207"
  license "Apache-2.0"

  depends_on "elixir" => :build

  def install
    system "mix", "local.hex", "--force"
    system "mix", "local.rebar", "--force"
    system "mix", "deps.get"
    system "mix", "compile"

    cd "apps/toska" do
      system "mix", "escript.build"
      bin.install "toska"
    end
  end

  test do
    assert_match "toska", shell_output("#{bin}/toska --help", 1)
  end
end
