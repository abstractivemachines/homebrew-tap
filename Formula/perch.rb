class Perch < Formula
  desc "Terminal dashboard for Git repositories, worktrees, and live diffs"
  homepage "https://github.com/abstractivemachines/perch"
  url "https://github.com/abstractivemachines/perch/archive/refs/tags/v0.1.8.tar.gz"
  sha256 "fc5a0da83ff4c0490e136fb9a9d88a680e3b01bcb2e094febe78ac2762796c63"
  license "MIT"

  depends_on "go" => :build
  depends_on "git"

  def install
    system "go", "build", *std_go_args, "./cmd/perch"
  end

  test do
    assert_equal "perch #{version}\n", shell_output("#{bin}/perch --version")

    ENV["XDG_CACHE_HOME"] = testpath/"cache"
    ENV["XDG_STATE_HOME"] = testpath/"state"
    system "git", "init", "-b", "main", testpath/"repo"
    (testpath/"repo/example.txt").write "Hello from Perch!\n"

    output = shell_output("#{bin}/perch status --offline --json --repo #{testpath}/repo")
    snapshot = JSON.parse(output)
    assert_equal true, snapshot.fetch("complete")
    repositories = snapshot.fetch("repositories")
    assert_equal 1, repositories.length
    worktrees = repositories.first.fetch("worktrees")
    assert_equal 1, worktrees.length
    assert_equal 1, worktrees.first.fetch("status").fetch("untracked")
  end
end
